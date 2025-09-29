import {Router} from 'express'
import passport from 'passport';
const router = Router()
import {index,viewBuscarAlumno} from '../controllers/BuscarAlumnoController.js'


router.post('/',index)

router.get('/',viewBuscarAlumno)

export default router