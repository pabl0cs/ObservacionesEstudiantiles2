import passport from 'passport'
import local from 'passport-local'
import jwt from 'passport-jwt'
//import crypto from 'crypto'
const localStrategy = local.Strategy
const JWTStrategy = jwt.Strategy
const ExtractJWT = jwt.ExtractJwt
import SesionService from '../services/SesionService.js'
import { isValidPassword } from '../utils.js'
const Sesion = new SesionService()
const initializePassport = () => {

    passport.use(new localStrategy({usernameField:'email'},async (email,password,done) => {
        try {
            const cliente = await Sesion.buscarClientePorCorreo(email)
            if(!cliente){
                return done(null,false)
            }
            if(!await isValidPassword(cliente.password,password)){
                return done(null,false)
            }
            return done(null,cliente)
        } catch (err) {
            return done(`Error al obtener el usuario: ${err}`)
        }
    }))

    const cookieExtractor = req => {
        let token = null
        if(req && req.cookies){
            token = req.cookies['cookieToken']
        }
        return token
    }

    passport.use('jwt',new JWTStrategy({
        jwtFromRequest: ExtractJWT.fromExtractors([cookieExtractor]),
        secretOrKey:'55a1d5f0e8bc2c0f4e5f67e83e14ab981d79fcfeb9d53ec3eed11252ddfbf10c'
    },async(jwt_payload,done) => {
        try {
            //Obtengo el id del cliente desde la cookie
            const {cliente_id} = jwt_payload.user
            //Por si el usuario ha sufrido cambios
            const user = await Sesion.buscarClientePorId(cliente_id)
            return done(null,user)
        } catch (err) {
            return done(err)
        }
    }))

    passport.serializeUser(async (cliente,done) => {
        done(null,cliente.cliente_id)
    })

    passport.deserializeUser(async (id,done) => {
        const cliente = await Sesion.buscarClientePorId(id)
        done(null,cliente)
    })

}
export default initializePassport