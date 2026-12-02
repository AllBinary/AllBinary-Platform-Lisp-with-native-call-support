;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot 
;;;;   
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.graphics.opengles.shader

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass NullShaderComposite (ShaderComposite)
  ())

(defvar NullShaderComposite.jcell_instance :jnone)
(defun NullShaderComposite.jstatic_instance ()
  (when (eq NullShaderComposite.jcell_instance :jnone) (setf NullShaderComposite.jcell_instance (NullShaderComposite.jnew_8 (slot-value (OpenGLCapabilities.jm_getInstance_0) 'f_VERSION_2_0) (vector (Shader.jnew_0) (Shader.jnew_0)) (CompositeShaderUpdater.jm_getInstance_0) (ShaderInitializer.jm_getInstance_0) (ModelViewProjection.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0) (NullOpenGLProcessorFactory.jm_getInstance_0))))
  NullShaderComposite.jcell_instance)
(defun (setf NullShaderComposite.jstatic_instance) (value) (setf NullShaderComposite.jcell_instance value))

    
(defun NullShaderComposite.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (NullShaderComposite.jstatic_instance)))))

    
(defun NullShaderComposite.jnew_8 (_requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
  (declare (ignorable _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor))
  (let ((this (make-instance 'NullShaderComposite)))
    (NullShaderComposite.jinit_8 this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
    this))

(defun NullShaderComposite.jinit_8 (this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor)
  (declare (ignorable this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor))
  (let ()
    (block jreturn
        (progn (JR.superInit "ShaderComposite" 8 this _requiresOpenGLVersion _shaderArray _compositeShaderUpdater _shaderInitializer _modelViewProjection _colorOpenGLProcessor _vertexOpenGLProcessor _disableProgramShaderOpenGLProcessor) nil)
        (setf (slot-value this 'f_useProgramShaderOpenGLProcessor) (NullOpenGLProcessorFactory.jm_getInstance_0))))
  this)
(JR.inheritStatics "NullShaderComposite" "ShaderComposite")


(JR.classPackage "NullShaderComposite" "org.allbinary.graphics.opengles.shader")

