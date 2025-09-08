import ObservacionService from '../services/ObservacionService.js'
import { generateToken,verifyToken } from '../utils.js'
const observacion = new ObservacionService()

const index = async(req,res) => {
    try {
        const obs = await observacion.obtenerTodasLasObservaciones()
        return res.status(200).json(obs)
    } catch (error) {
        console.log(error)
    }
}





export {index}