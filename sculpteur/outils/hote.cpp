// Petit hote Luau : Vector3 + lecture/ecriture de fichiers. Sert a executer les recettes hors de Roblox.
#include "lua.h"
#include "lualib.h"
#include "luacode.h"
#include "Luau/CodeGen.h"
#include <cmath>
#include <cstring>
#include <cstdio>
#include <string>
#include <ctime>
#include <algorithm>
static int vidx(lua_State*L){const float*v=luaL_checkvector(L,1);const char*k=luaL_checkstring(L,2);
 if(!strcmp(k,"Magnitude")){lua_pushnumber(L,sqrtf(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]));return 1;}
 if(!strcmp(k,"Unit")){float m=sqrtf(v[0]*v[0]+v[1]*v[1]+v[2]*v[2]);lua_pushvector(L,v[0]/m,v[1]/m,v[2]/m);return 1;}
 luaL_error(L,"Vector3 : champ inconnu %s",k);return 0;}
static int vnc(lua_State*L){const char*k=lua_namecallatom(L,nullptr);const float*a=luaL_checkvector(L,1);const float*b=luaL_checkvector(L,2);
 if(!strcmp(k,"Cross")){lua_pushvector(L,a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]);return 1;}
 if(!strcmp(k,"Dot")){lua_pushnumber(L,a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);return 1;}
 if(!strcmp(k,"Min")){lua_pushvector(L,std::min(a[0],b[0]),std::min(a[1],b[1]),std::min(a[2],b[2]));return 1;}
 if(!strcmp(k,"Max")){lua_pushvector(L,std::max(a[0],b[0]),std::max(a[1],b[1]),std::max(a[2],b[2]));return 1;}
 if(!strcmp(k,"Lerp")){float t=(float)luaL_checknumber(L,3);lua_pushvector(L,a[0]+(b[0]-a[0])*t,a[1]+(b[1]-a[1])*t,a[2]+(b[2]-a[2])*t);return 1;}
 luaL_error(L,"Vector3 : methode inconnue %s",k);return 0;}
static int vnew(lua_State*L){lua_pushvector(L,(float)luaL_optnumber(L,1,0),(float)luaL_optnumber(L,2,0),(float)luaL_optnumber(L,3,0));return 1;}
static int lire(lua_State*L){FILE*f=fopen(luaL_checkstring(L,1),"rb");if(!f)return 0;std::string s;char b[65536];size_t n;while((n=fread(b,1,sizeof b,f))>0)s.append(b,n);fclose(f);lua_pushlstring(L,s.data(),s.size());return 1;}
static int ecrire(lua_State*L){FILE*f=fopen(luaL_checkstring(L,1),"wb");if(!f)luaL_error(L,"ecriture impossible");size_t n;const void*p;if(lua_isbuffer(L,2))p=lua_tobuffer(L,2,&n);else p=luaL_checklstring(L,2,&n);fwrite(p,1,n,f);fclose(f);return 0;}
static int charger(lua_State*L){size_t n;const char*s=luaL_checklstring(L,1,&n);const char*nm=luaL_optstring(L,2,"code");lua_CompileOptions o={};o.optimizationLevel=2;o.debugLevel=1;o.vectorLib="Vector3";o.vectorCtor="new";o.vectorType="Vector3";size_t bn;char*bc=luau_compile(s,n,&o,&bn);int r=luau_load(L,nm,bc,bn,0);free(bc);if(r){lua_pushnil(L);lua_insert(L,-2);return 2;}
 Luau::CodeGen::CompilationOptions co;Luau::CodeGen::compile(L,-1,co);return 1;}
static int horloge(lua_State*L){lua_pushnumber(L,clock()/(double)CLOCKS_PER_SEC);return 1;}
int main(int c,char**v){lua_State*L=luaL_newstate();if(Luau::CodeGen::isSupported())Luau::CodeGen::create(L);luaL_openlibs(L);
 lua_callbacks(L)->useratom=nullptr;
 lua_pushvector(L,0,0,0);lua_newtable(L);lua_pushcfunction(L,vidx,"idx");lua_setfield(L,-2,"__index");lua_pushcfunction(L,vnc,"nc");lua_setfield(L,-2,"__namecall");lua_setmetatable(L,-2);lua_pop(L,1);
 lua_newtable(L);lua_pushcfunction(L,vnew,"new");lua_setfield(L,-2,"new");
 auto k=[&](const char*n,float x,float y,float z){lua_pushvector(L,x,y,z);lua_setfield(L,-2,n);};k("zero",0,0,0);k("one",1,1,1);k("xAxis",1,0,0);k("yAxis",0,1,0);k("zAxis",0,0,1);lua_setglobal(L,"Vector3");
 lua_pushcfunction(L,lire,"lire");lua_setglobal(L,"lire");lua_pushcfunction(L,ecrire,"ecrire");lua_setglobal(L,"ecrire");lua_pushcfunction(L,charger,"charger");lua_setglobal(L,"charger");lua_pushcfunction(L,horloge,"h");lua_setglobal(L,"horloge");
 lua_newtable(L);for(int i=2;i<c;i++){lua_pushstring(L,v[i]);lua_rawseti(L,-2,i-1);}lua_setglobal(L,"arg");
 lua_pushcfunction(L,lire,"l");lua_pushstring(L,v[1]);lua_call(L,1,1);lua_pushcfunction(L,charger,"c");lua_insert(L,-2);lua_pushstring(L,v[1]);lua_call(L,2,2);if(lua_isnil(L,-2)){fprintf(stderr,"%s\n",lua_tostring(L,-1));return 1;}lua_pop(L,1);
 lua_State*T=lua_newthread(L);lua_pushvalue(L,-2);lua_xmove(L,T,1);int r=lua_resume(T,nullptr,0);if(r!=0){fprintf(stderr,"ERREUR %s\n%s\n",lua_tostring(T,-1),lua_debugtrace(T));return 1;}return 0;}
