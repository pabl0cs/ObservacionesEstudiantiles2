import config from '../config/config.js'
import knex from 'knex'
export default class SesionService{
    constructor(){
        this.knex = knex(config)
    }
    
    async buscarClientePorCorreo(email){
        return this.knex('clientes').select('*').where({correo:email}).first()
    }

    async buscarClientePorId(id){
        return this.knex('clientes').select('*').where({cliente_id:id}).first()
    }
}