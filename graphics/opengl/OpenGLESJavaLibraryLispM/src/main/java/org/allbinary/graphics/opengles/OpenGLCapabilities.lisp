;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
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
;;;; package org.allbinary.graphics.opengles

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass OpenGLCapabilities (JObject)
  ((f_logUtil :initform nil)
   (f_CUSTOM_GL_SURFACE_VIEW :initform nil)
   (f_stringUtil :initform nil)
   (f_initialized :initform nil)
   (f_glVersionString :initform nil)
   (f_glShaderVersionString :initform nil)
   (f_shaderVersion :initform 0)
   (f_glRenderer :initform nil)
   (f_glVendor :initform nil)
   (f_glExtensions :initform nil)
   (f_possiblyAccelerated :initform nil)
   (f_acceleratedString :initform nil)
   (f_maxTextureSize :initform 0)
   (f_VERSION_1_0 :initform nil)
   (f_VERSION_1_1 :initform nil)
   (f_VERSION_2_0 :initform nil)
   (f_VERSION_3_0 :initform nil)
   (f_VERSION_3_1 :initform nil)
   (f_VERSION_3_2 :initform nil)
   (f_VERSION_HIGHER_THAN_EXISTS :initform nil)
   (f_VERSION_UNK :initform nil)
   (f_GL_EXT_GPU_SHADER_100 :initform nil)
   (f_GL_EXT_GPU_SHADER4 :initform nil)
   (f_glVersion :initform nil)
   (f_glInstanceVersion :initform nil)
   (f_glExtensionDrawTexture :initform nil)
   (f_glThreedDrawTexture :initform nil)
   (f_glExtensionGPUShader4 :initform nil)
   (f_glExtensionGPUShader100 :initform nil)
   (f_vertexBufferObjectSupport :initform nil)))

(defvar OpenGLCapabilities.jcell_instance :jnone)
(defun OpenGLCapabilities.jstatic_instance ()
  (when (eq OpenGLCapabilities.jcell_instance :jnone) (setf OpenGLCapabilities.jcell_instance (OpenGLCapabilities.jnew_0)))
  OpenGLCapabilities.jcell_instance)
(defun (setf OpenGLCapabilities.jstatic_instance) (value) (setf OpenGLCapabilities.jcell_instance value))

    
(defun OpenGLCapabilities.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (OpenGLCapabilities.jstatic_instance)))))

    
(defun OpenGLCapabilities.jnew_0 ()
  (let ((this (make-instance 'OpenGLCapabilities)))
    (OpenGLCapabilities.jinit_0 this)
    this))

(defun OpenGLCapabilities.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_CUSTOM_GL_SURFACE_VIEW) t)
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_initialized) nil)
    (setf (slot-value this 'f_glVersionString) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_glShaderVersionString) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_shaderVersion) 0)
    (setf (slot-value this 'f_glRenderer) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_glVendor) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_glExtensions) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_acceleratedString) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
    (setf (slot-value this 'f_maxTextureSize) 64)
    (setf (slot-value this 'f_VERSION_1_0) "1.0")
    (setf (slot-value this 'f_VERSION_1_1) "1.1")
    (setf (slot-value this 'f_VERSION_2_0) "2.0")
    (setf (slot-value this 'f_VERSION_3_0) "3.0")
    (setf (slot-value this 'f_VERSION_3_1) "3.1")
    (setf (slot-value this 'f_VERSION_3_2) "3.2")
    (setf (slot-value this 'f_VERSION_HIGHER_THAN_EXISTS) "999.999")
    (setf (slot-value this 'f_VERSION_UNK) "Unk")
    (setf (slot-value this 'f_GL_EXT_GPU_SHADER_100) "GL_ARB_shading_language_100")
    (setf (slot-value this 'f_GL_EXT_GPU_SHADER4) "GL_EXT_gpu_shader4")
    (setf (slot-value this 'f_glVersion) (slot-value this 'f_glVersionString))
    (setf (slot-value this 'f_glInstanceVersion) (slot-value this 'f_VERSION_UNK))
    
    
    
    
    
  (let ()
    (block jreturn nil))
  this)

    
(unless (fboundp 'jm_isInitialized_0) (defgeneric jm_isInitialized_0 (this)))
(defmethod jm_isInitialized_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_initialized)))))

    
(unless (fboundp 'jm_requireInitialization_0) (defgeneric jm_requireInitialization_0 (this)))
(defmethod jm_requireInitialization_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_initCapabilities_1) (defgeneric jm_initCapabilities_1 (this p1)))
(defmethod jm_initCapabilities_1 ((this OpenGLCapabilities) _gl)
  (declare (ignorable this _gl))
  (let (_METHOD_NAME _features _openGLFeatureFactory _openGLImageSpecificFactory _stringBuffer _GL_SHADING_LANGUAGE_VERSION _startIndex _commonStrings _stringUtil _maxTextureSizeArray)
  (declare (ignorable _METHOD_NAME _features _openGLFeatureFactory _openGLImageSpecificFactory _stringBuffer _GL_SHADING_LANGUAGE_VERSION _startIndex _commonStrings _stringUtil _maxTextureSizeArray))
    (block jreturn
        (setf _METHOD_NAME "initGLCapabilities")
        (handler-case (progn
            (setf _features (Features.jm_getInstance_0))
            (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
            (setf _openGLImageSpecificFactory (OpenGLImageSpecificFactory.jm_getInstance_0))
            (setf _stringBuffer (StringMaker.jnew_0))
            (setf (slot-value this 'f_glVersionString) (jm_glGetString_1 _gl (GL10.jstatic_GL_VERSION)))
            (setf _GL_SHADING_LANGUAGE_VERSION #x8b8c)
            (setf (slot-value this 'f_glShaderVersionString) (jm_glGetString_1 _gl _GL_SHADING_LANGUAGE_VERSION))
            (if (null (slot-value this 'f_glShaderVersionString))
                (progn
                (setf (slot-value this 'f_glShaderVersionString) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))))
            (handler-case (progn
                (if (and (not (null (slot-value this 'f_glShaderVersionString))) (>= (JR.indexOf (slot-value this 'f_glShaderVersionString) (char-code #\.)) 0))
                    (progn
                    (setf _startIndex (JR.lastIndexOf (slot-value this 'f_glShaderVersionString) (char-code #\ )))
                    (if (>= _startIndex 0)
                        (progn
                        (setf (slot-value this 'f_glShaderVersionString) (JR.substring (slot-value this 'f_glShaderVersionString) (JR.i32 (+ _startIndex 1))))))
                    (setf (slot-value this 'f_shaderVersion) (Integer.jm_parseInt_1 (JR.replace (slot-value this 'f_glShaderVersionString) (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this _METHOD_NAME _e))))
            (setf (slot-value this 'f_glRenderer) (jm_glGetString_1 _gl (GL10.jstatic_GL_RENDERER)))
            (setf (slot-value this 'f_glVendor) (jm_glGetString_1 _gl (GL10.jstatic_GL_VENDOR)))
            (setf (slot-value this 'f_glExtensions) (jm_glGetString_1 _gl (GL10.jstatic_GL_EXTENSIONS)))
            (if (>= (JR.indexOf (slot-value this 'f_glExtensions) (slot-value this 'f_GL_EXT_GPU_SHADER_100)) 0)
                (progn
                (setf (slot-value this 'f_glExtensionGPUShader100) t))
                (progn
                (setf (slot-value this 'f_glExtensionGPUShader100) nil)))
            (if (>= (JR.indexOf (slot-value this 'f_glExtensions) (slot-value this 'f_GL_EXT_GPU_SHADER4)) 0)
                (progn
                (setf (slot-value this 'f_glExtensionGPUShader4) t))
                (progn
                (setf (slot-value this 'f_glExtensionGPUShader4) nil)))
            (if (null (slot-value this 'f_glRenderer))
                (progn
                (setf (slot-value this 'f_glRenderer) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))))
            (if (>= (JR.indexOf (JR.toLowerCase (slot-value this 'f_glRenderer)) "pixelflinger") 0)
                (progn
                (setf (slot-value this 'f_acceleratedString) (JR.concat "Probably Not for " (slot-value this 'f_glRenderer)))
                (setf (slot-value this 'f_possiblyAccelerated) nil))
                (progn
                (setf (slot-value this 'f_acceleratedString) (JR.concat "Probably for " (slot-value this 'f_glRenderer)))
                (setf (slot-value this 'f_possiblyAccelerated) t)))
            (setf (slot-value this 'f_glExtensionDrawTexture) nil)
            (if (null (slot-value this 'f_glVersionString))
                (progn
                (setf (slot-value this 'f_glVersionString) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))
                (setf (slot-value this 'f_glVersion) (slot-value this 'f_VERSION_UNK)))
                (if (>= (JR.indexOf (slot-value this 'f_glVersionString) " 1.0") 0)
                (progn
                (setf (slot-value this 'f_glVersion) (slot-value this 'f_VERSION_1_0)))
                (if (>= (JR.indexOf (slot-value this 'f_glVersionString) " 1.1") 0)
                (progn
                (setf (slot-value this 'f_glVersion) (slot-value this 'f_VERSION_1_1)))
                (progn
                (setf (slot-value this 'f_glVersion) (slot-value this 'f_VERSION_UNK))))))
            (if (typep _gl 'GL11)
                (progn
                (setf (slot-value this 'f_glInstanceVersion) (slot-value this 'f_VERSION_1_1)))
                (if (typep _gl 'GL10)
                (progn
                (setf (slot-value this 'f_glInstanceVersion) (slot-value this 'f_VERSION_1_0)))))
            (if (null (slot-value this 'f_glVendor))
                (progn
                (setf (slot-value this 'f_glVendor) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))))
            (if (null (slot-value this 'f_glExtensions))
                (progn
                (setf (slot-value this 'f_glExtensions) (slot-value (slot-value this 'f_stringUtil) 'f_EMPTY_STRING))))
            (if (slot-value this 'f_possiblyAccelerated)
                (progn
                (PreLogUtil.jm_put_3 (jm_toString_0 (jm_appendboolean_1 (jm_append_1 (jm_appendboolean_1 (jm_append_1 (StringMaker.jnew_0) "VBO:?") (eq (slot-value this 'f_glInstanceVersion) (slot-value this 'f_VERSION_1_1))) "||") (jm_isExtension_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_VERTEX_BUFFER_OBJECT)))) this _METHOD_NAME)
                (if (or (eq (slot-value this 'f_glInstanceVersion) (slot-value this 'f_VERSION_1_1)) (jm_isExtension_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_VERTEX_BUFFER_OBJECT)))
                    (progn
                    (if (AndroidUtil.jm_isAndroid_0)
                        (progn
                        (PreLogUtil.jm_put_3 "VBO implementation was detected, but disabled by default for Android" this _METHOD_NAME))
                        (progn
                        (PreLogUtil.jm_put_3 "VBO implementation was detected, but disabled for now" this _METHOD_NAME)))))))
            (setf _stringUtil (StringUtil.jm_getInstance_0))
            (if (jm_isDefault_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_AUTO_SELECT))
                (progn
                (if (slot-value this 'f_vertexBufferObjectSupport)
                    (progn
                    (jm_setImageFactory_1 _openGLImageSpecificFactory (OpenGLESGL11VBOImageFactory.jnew_0)))
                    (progn
                    (jm_append_1 _stringBuffer "OpenGL is on but ")
                    (jm_append_1 _stringBuffer (jm_toString_1 _stringUtil (slot-value _openGLFeatureFactory 'f_OPENGL_DRAW_TEXTURE)))
                    (jm_append_1 _stringBuffer " was not available")
                    (PreLogUtil.jm_put_3 (jm_toString_0 _stringBuffer) this _METHOD_NAME)
                    (jm_setImageFactory_1 _openGLImageSpecificFactory (OpenGLESGL10ImageFactory.jnew_0)))))
                (progn
                (jm_append_1 _stringBuffer (jm_toString_1 _stringUtil (slot-value _openGLFeatureFactory 'f_OPENGL_AUTO_SELECT)))
                (jm_append_1 _stringBuffer " is not on")
                (PreLogUtil.jm_put_3 (jm_toString_0 _stringBuffer) this _METHOD_NAME)
                (jm_setImageFactory_1 _openGLImageSpecificFactory (OpenGLESGL10ImageFactory.jnew_0))))
            (setf _maxTextureSizeArray (JR.tagArray "I" (JR.newArray 0 1)))
            (jm_glGetIntegerv_3 _gl (GL10.jstatic_GL_MAX_TEXTURE_SIZE) _maxTextureSizeArray 0)
            (setf (slot-value this 'f_maxTextureSize) (aref _maxTextureSizeArray 0))
            (setf (slot-value this 'f_initialized) t))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value _commonStrings 'f_EXCEPTION) this _METHOD_NAME _e)))))))

    
(unless (fboundp 'jm_isExtension_1) (defgeneric jm_isExtension_1 (this p1)))
(defmethod jm_isExtension_1 ((this OpenGLCapabilities) _gameFeature)
  (declare (ignorable this _gameFeature))
  (let (_index)
  (declare (ignorable _index))
    (block jreturn
        (setf _index (JR.indexOf (slot-value this 'f_glExtensions) (jm_getName_0 _gameFeature)))
        (if (>= _index 0)
            (progn
            (return-from jreturn t))
            (progn
            (return-from jreturn nil))))))

    
(unless (fboundp 'jm_isGlExtensionDrawTexture_0) (defgeneric jm_isGlExtensionDrawTexture_0 (this)))
(defmethod jm_isGlExtensionDrawTexture_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glExtensionDrawTexture)))))

    
(unless (fboundp 'jm_isGlExtensionGPUShader100_0) (defgeneric jm_isGlExtensionGPUShader100_0 (this)))
(defmethod jm_isGlExtensionGPUShader100_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_glExtensionGPUShader100)))))

    
(unless (fboundp 'jm_isGlExtensionGPUShader4_0) (defgeneric jm_isGlExtensionGPUShader4_0 (this)))
(defmethod jm_isGlExtensionGPUShader4_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glExtensionGPUShader4)))))

    
(unless (fboundp 'jm_getGlVersion_0) (defgeneric jm_getGlVersion_0 (this)))
(defmethod jm_getGlVersion_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glVersion)))))

    
(unless (fboundp 'jm_getGlVersionString_0) (defgeneric jm_getGlVersionString_0 (this)))
(defmethod jm_getGlVersionString_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glVersionString)))))

    
(unless (fboundp 'jm_getGlShaderVersion_0) (defgeneric jm_getGlShaderVersion_0 (this)))
(defmethod jm_getGlShaderVersion_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glShaderVersionString)))))

    
(unless (fboundp 'jm_isGlThreedDrawTexture_0) (defgeneric jm_isGlThreedDrawTexture_0 (this)))
(defmethod jm_isGlThreedDrawTexture_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glThreedDrawTexture)))))

    
(unless (fboundp 'jm_getGlRenderer_0) (defgeneric jm_getGlRenderer_0 (this)))
(defmethod jm_getGlRenderer_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_glRenderer)))))

    
(unless (fboundp 'jm_isVertexBufferObjectSupport_0) (defgeneric jm_isVertexBufferObjectSupport_0 (this)))
(defmethod jm_isVertexBufferObjectSupport_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (return-from jreturn (slot-value this 'f_vertexBufferObjectSupport)))))

    
(unless (fboundp 'jm_isTextureSizeValid_1) (defgeneric jm_isTextureSizeValid_1 (this p1)))
(defmethod jm_isTextureSizeValid_1 ((this OpenGLCapabilities) _widthAndHeight)
  (declare (ignorable this _widthAndHeight))
  (let ()
    (block jreturn
        (jm_requireInitialization_0 this)
        (if (>= (slot-value this 'f_maxTextureSize) _widthAndHeight)
            (progn
            (return-from jreturn t)))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this OpenGLCapabilities))
  (declare (ignorable this))
  (let (_commonSeps _stringBuffer _tokenizer _list _size _index _commonStrings)
  (declare (ignorable _commonSeps _stringBuffer _tokenizer _list _size _index _commonStrings))
    (block jreturn
        (setf _commonSeps (CommonSeps.jm_getInstance_0))
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "GL_VERSION: ")
        (jm_append_1 _stringBuffer (slot-value this 'f_glVersionString))
        (jm_append_1 _stringBuffer " GL_SHADING_LANGUAGE_VERSION: ")
        (jm_append_1 _stringBuffer (slot-value this 'f_glShaderVersionString))
        (jm_append_1 _stringBuffer " GL_RENDERER: ")
        (jm_append_1 _stringBuffer (slot-value this 'f_glRenderer))
        (jm_append_1 _stringBuffer " GL_VENDOR: ")
        (jm_append_1 _stringBuffer (slot-value this 'f_glVendor))
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_NEW_LINE))
        (jm_append_1 _stringBuffer " Is Accelerated: ")
        (jm_append_1 _stringBuffer (slot-value this 'f_acceleratedString))
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_NEW_LINE))
        (jm_append_1 _stringBuffer " VBO Support: ")
        (jm_appendboolean_1 _stringBuffer (jm_isVertexBufferObjectSupport_0 this))
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_NEW_LINE))
        (jm_append_1 _stringBuffer " Max Texture Size: ")
        (jm_appendint_1 _stringBuffer (slot-value this 'f_maxTextureSize))
        (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_NEW_LINE))
        (jm_append_1 _stringBuffer " GL_EXTENSIONS: ")
        (handler-case (progn
            (setf _tokenizer (Tokenizer.jnew_1 (slot-value _commonSeps 'f_SPACE)))
            (setf _list (jm_getTokensFromString_2 _tokenizer (slot-value this 'f_glExtensions) (BasicArrayListD.jnew_0)))
            (setf _size (jm_size_0 _list))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (jm_append_1 _stringBuffer (slot-value _commonSeps 'f_NEW_LINE))
                (jm_append_1 _stringBuffer (jm_toString_1 (slot-value this 'f_stringUtil) (aref (slot-value _list 'f_objectArray) _index))))
                    (setf _index (JR.i32 (+ _index 1)))))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (setf _commonStrings (CommonStrings.jm_getInstance_0))
            (PreLogUtil.jm_putOE_4 (slot-value _commonStrings 'f_EXCEPTION) this (slot-value _commonStrings 'f_TOSTRING) _e))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "OpenGLCapabilities" "org.allbinary.graphics.opengles")

