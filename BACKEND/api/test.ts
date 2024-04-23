'use strict' 

function readonly( target, property, descriptor ){
	console.log( "@READONLY" )
}

class Patrimoine {
	constructor( name ){
  	this.name = name
  }
  
  get(){
  	return this.name
  }
  
  @readonly
  set( value ){
  	this.name = value + ' ---' 
  }
}

let pat = new Patrimoine( 'Immeubles' )

console.log( pat.name )

 pat.set( 'Villes' )

console.log( pat.name )
