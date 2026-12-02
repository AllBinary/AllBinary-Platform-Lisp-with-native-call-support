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

(defclass OpenGLConfiguration (JObject)
  ((f_logUtil :initform nil)
   (f_FILE :initform nil)
   (f_commonStrings :initform nil)
   (f_tsUtil :initform nil)
   (f_opengl :initform nil)
   (f_type :initform nil)
   (f_imageColor :initform nil)
   (f_color :initform nil)
   (f_versionSelector :initform nil)))

(defvar OpenGLConfiguration.jcell_instance :jnone)
(defun OpenGLConfiguration.jstatic_instance ()
  (when (eq OpenGLConfiguration.jcell_instance :jnone) (setf OpenGLConfiguration.jcell_instance (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  OpenGLConfiguration.jcell_instance)
(defun (setf OpenGLConfiguration.jstatic_instance) (value) (setf OpenGLConfiguration.jcell_instance value))

    
(defun OpenGLConfiguration.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (if (eq (OpenGLConfiguration.jstatic_instance) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (OpenGLConfiguration.jstatic_instance) (OpenGLConfiguration.jnew_0))))
        (return-from jreturn (OpenGLConfiguration.jstatic_instance)))))

    
(defun OpenGLConfiguration.jnew_0 ()
  (let ((this (make-instance 'OpenGLConfiguration)))
    (OpenGLConfiguration.jinit_0 this)
    this))

(defun OpenGLConfiguration.jinit_0 (this)
  (declare (ignorable this))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_FILE) "OpenGLConfiguration.dat")
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
    (setf (slot-value this 'f_opengl) nil)
    (setf (slot-value this 'f_type) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AS_GAME_THREAD))
    (setf (slot-value this 'f_imageColor) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_IMAGE_COLOR_DEPTH_4444))
    (setf (slot-value this 'f_color) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_IMAGE_COLOR_DEPTH_4444))
    (setf (slot-value this 'f_versionSelector) (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL_AUTO_SELECT))
  (let ()
    (block jreturn
        (handler-case (progn
            (if (jm_isFile_1 (FileFactory.jm_getInstance_0) (slot-value this 'f_FILE))
                (progn
                (jm_read_0 this))
                (progn
                (jm_write_0 this))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR) _e))))))
  this)

    
(unless (fboundp 'jm_read_0) (defgeneric jm_read_0 (this)))
(defmethod jm_read_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let (_openGLFeatureFactory _fileInputStreamFactory _fileInputStream _dataInputStream _openGLValue _version _type _imageColor _color)
  (declare (ignorable _openGLFeatureFactory _fileInputStreamFactory _fileInputStream _dataInputStream _openGLValue _version _type _imageColor _color))
    (block jreturn
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
        (setf _fileInputStream (jm_getFileInputStreamInstance_2 _fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value this 'f_FILE)))
        (setf _dataInputStream (DataInputStream.jnew_1 _fileInputStream))
        (setf _openGLValue (jm_readInt_0 _dataInputStream))
        (if (= _openGLValue 0)
            (progn
            (jm_setOpenGL_1 this nil))
            (if (= _openGLValue 1)
            (progn
            (jm_setOpenGL_1 this t))
            (progn
            (JR.throw (JR.newException "Exception" "Invalid OpenGL Setting")))))
        (setf _version (jm_readUTF_0 _dataInputStream))
        (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _version (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_AUTO_SELECT))) 0)
            (progn
            (jm_setVersionSelector_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_AUTO_SELECT)))
            (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _version (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_MINIMUM))) 0)
            (progn
            (jm_setVersionSelector_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_MINIMUM)))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "OpenGLConfiguration: Error reading version selector: " _version))))))
        (setf _type (jm_readUTF_0 _dataInputStream))
        (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _type (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_AS_GAME_THREAD))) 0)
            (progn
            (jm_setType_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_AS_GAME_THREAD)))
            (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _type (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS))) 0)
            (progn
            (jm_setType_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)))
            (progn
            (JR.throw (JR.newException "Exception" "OpenGLConfiguration: Error reading image color")))))
        (setf _imageColor (jm_readUTF_0 _dataInputStream))
        (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _imageColor (jm_getName_0 (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444))) 0)
            (progn
            (jm_setImageColor_1 this (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444)))
            (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _imageColor (jm_getName_0 (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444))) 0)
            (progn
            (jm_setImageColor_1 this (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444)))
            (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _imageColor (jm_getName_0 (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444))) 0)
            (progn
            (jm_setImageColor_1 this (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444)))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "OpenGLConfiguration: Error reading image color: " _imageColor)))))))
        (setf _color (jm_readUTF_0 _dataInputStream))
        (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _color (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_4444))) 0)
            (progn
            (jm_setColor_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_4444)))
            (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _color (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_565))) 0)
            (progn
            (jm_setColor_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_565)))
            (if (= (jm_compareTo_2 (slot-value this 'f_tsUtil) _color (jm_getName_0 (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_8888))) 0)
            (progn
            (jm_setColor_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_8888)))
            (progn
            (JR.throw (JR.newException "Exception" (JR.concat "OpenGLConfiguration: Error reading color: " _color)))))))
        (PreLogUtil.jm_put_3 (JR.concat "Read Configuration: " (jm_toString_0 this)) this "read"))))

    
(unless (fboundp 'jm_write_0) (defgeneric jm_write_0 (this)))
(defmethod jm_write_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let (_closeable _fileInputStreamFactory _fileOutputStream _dataOutputStream)
  (declare (ignorable _closeable _fileInputStreamFactory _fileOutputStream _dataOutputStream))
    (block jreturn
        (setf _closeable (NullCloseable.jstatic_NULL_CLOSEABLE))
        (unwind-protect (handler-case (progn
            (PreLogUtil.jm_put_3 (JR.concat "Write Configuration: " (jm_toString_0 this)) this "write")
            (setf _fileInputStreamFactory (FileStreamFactory.jm_getInstance_0))
            (setf _fileOutputStream (jm_getFileOutputStreamInstance_2 _fileInputStreamFactory (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value this 'f_FILE)))
            (setf _dataOutputStream (AbDataOutputStream.jnew_1 _fileOutputStream))
            (setf _closeable _dataOutputStream)
            (if (jm_isOpenGL_0 this)
                (progn
                (jm_writeInt_1 _dataOutputStream 1))
                (progn
                (jm_writeInt_1 _dataOutputStream 0)))
            (jm_writeUTF_1 _dataOutputStream (jm_getName_0 (jm_getVersionSelector_0 this)))
            (jm_writeUTF_1 _dataOutputStream (jm_getName_0 (jm_getType_0 this)))
            (jm_writeUTF_1 _dataOutputStream (jm_getName_0 (jm_getImageColor_0 this)))
            (jm_writeUTF_1 _dataOutputStream (jm_getName_0 (jm_getColor_0 this)))
            (jm_flush_0 _dataOutputStream))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (JR.throw _e))))
            (progn
            (jm_close_1 (StreamUtil.jm_getInstance_0) _closeable))))))

    
(unless (fboundp 'jm_init_0) (defgeneric jm_init_0 (this)))
(defmethod jm_init_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let (_features _openGLFeatureFactory)
  (declare (ignorable _features _openGLFeatureFactory))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (if (jm_isChangedFeature_1 (ChangedGameFeatureListener.jm_getInstance_0) (slot-value (MainFeatureFactory.jm_getInstance_0) 'f_STATIC))
            (progn
            (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
            (if (jm_isOpenGL_0 this)
                (progn
                (if (or (or (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D)) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_3D))) (jm_isFeature_1 _features (slot-value _openGLFeatureFactory 'f_OPENGL_2D_AND_3D)))
                    (progn
                    (if (not (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL)))
                        (progn
                        (jm_putF_3 (slot-value this 'f_logUtil) "Turning on OpenGL as Default" this (slot-value (slot-value this 'f_commonStrings) 'f_INIT))
                        (jm_addDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))
                        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Using OpenGL Type Feature: " (JR.str (jm_getType_0 this))) this (slot-value (slot-value this 'f_commonStrings) 'f_INIT))
                        (jm_addDefault_1 _features (jm_getType_0 this))
                        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Using OpenGL ImageColor Feature: " (JR.str (jm_getImageColor_0 this))) this (slot-value (slot-value this 'f_commonStrings) 'f_INIT))
                        (jm_addDefault_1 _features (jm_getImageColor_0 this))
                        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Using OpenGL Color Feature: " (JR.str (jm_getColor_0 this))) this (slot-value (slot-value this 'f_commonStrings) 'f_INIT))
                        (jm_addDefault_1 _features (jm_getColor_0 this))
                        (jm_putF_3 (slot-value this 'f_logUtil) (JR.concat "Using OpenGL Version Selector Feature: " (JR.str (jm_getVersionSelector_0 this))) this (slot-value (slot-value this 'f_commonStrings) 'f_INIT))
                        (jm_addDefault_1 _features (jm_getVersionSelector_0 this)))))
                    (progn
                    (jm_putF_3 (slot-value this 'f_logUtil) "OpenGL is enabled, but this game does not support OpenGL (Probably from installing with the same package name from a game that had OpenGL available)" this (slot-value (slot-value this 'f_commonStrings) 'f_INIT)))))
                (progn
                (jm_putF_3 (slot-value this 'f_logUtil) "OpenGL is Off" this (slot-value (slot-value this 'f_commonStrings) 'f_INIT)))))
            (progn
            (if (and (jm_isOpenGL_0 this) (not (jm_isDefault_1 _features (slot-value (OpenGLFeatureFactory.jm_getInstance_0) 'f_OPENGL))))
                (progn
                (PreLogUtil.jm_put_3 "OpenGL is set but not Enabled since statics where not cleared (Reboot or Complete exit is Required)" this (slot-value (slot-value this 'f_commonStrings) 'f_INIT))))))
        (PreLogUtil.jm_put_3 (jm_toString_0 this) this (slot-value (slot-value this 'f_commonStrings) 'f_INIT)))))

    
(unless (fboundp 'jm_update_2) (defgeneric jm_update_2 (this p1 p2)))
(defmethod jm_update_2 ((this OpenGLConfiguration) _gameFeature _colorLocked)
  (declare (ignorable this _gameFeature _colorLocked))
  (let (_features _openGLFeatureFactory _modified)
  (declare (ignorable _features _openGLFeatureFactory _modified))
    (block jreturn
        (setf _features (Features.jm_getInstance_0))
        (setf _openGLFeatureFactory (OpenGLFeatureFactory.jm_getInstance_0))
        (setf _modified nil)
        (if (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL))
            (progn
            (if (jm_isFeature_1 _features _gameFeature)
                (progn
                (if (not (jm_isOpenGL_0 this))
                    (progn
                    (jm_setOpenGL_1 this t)
                    (setf _modified t))))
                (progn
                (if (jm_isOpenGL_0 this)
                    (progn
                    (jm_setOpenGL_1 this nil)
                    (setf _modified t)))))))
        (if (or (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_AND_GAME_HAVE_DIFFERENT_THREADS)) (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_AS_GAME_THREAD)))
            (progn
            (if (jm_isFeature_1 _features _gameFeature)
                (progn
                (if (not (eq _gameFeature (jm_getType_0 this)))
                    (progn
                    (jm_setType_1 this _gameFeature)
                    (setf _modified t)))))))
        (if (or (or (eq _gameFeature (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444)) (eq _gameFeature (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_565))) (eq _gameFeature (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_8888)))
            (progn
            (if (jm_isFeature_1 _features _gameFeature)
                (progn
                (if (not (eq (jm_getImageColor_0 this) _gameFeature))
                    (progn
                    (jm_setImageColor_1 this _gameFeature)
                    (if _colorLocked
                        (progn
                        (if (eq _gameFeature (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_4444))
                            (progn
                            (jm_setColor_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_4444)))
                            (if (eq _gameFeature (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_565))
                            (progn
                            (jm_setColor_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_565)))
                            (if (eq _gameFeature (slot-value _openGLFeatureFactory 'f_IMAGE_COLOR_DEPTH_8888))
                            (progn
                            (jm_setColor_1 this (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_8888))))))))
                    (setf _modified t)))))))
        (if (or (or (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_4444)) (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_565))) (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_COLOR_DEPTH_8888)))
            (progn
            (if (jm_isFeature_1 _features _gameFeature)
                (progn
                (if (not (eq (jm_getColor_0 this) _gameFeature))
                    (progn
                    (jm_setColor_1 this _gameFeature)
                    (setf _modified t)))))))
        (if (or (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_AUTO_SELECT)) (eq _gameFeature (slot-value _openGLFeatureFactory 'f_OPENGL_MINIMUM)))
            (progn
            (if (jm_isFeature_1 _features _gameFeature)
                (progn
                (jm_setVersionSelector_1 this _gameFeature)))
            (setf _modified t)))
        (if _modified
            (progn
            (jm_write_0 this))))))

    
(unless (fboundp 'jm_setOpenGL_1) (defgeneric jm_setOpenGL_1 (this p1)))
(defmethod jm_setOpenGL_1 ((this OpenGLConfiguration) _opengl)
  (declare (ignorable this _opengl))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_opengl) _opengl))))

    
(unless (fboundp 'jm_isOpenGL_0) (defgeneric jm_isOpenGL_0 (this)))
(defmethod jm_isOpenGL_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_opengl)))))

    
(unless (fboundp 'jm_setImageColor_1) (defgeneric jm_setImageColor_1 (this p1)))
(defmethod jm_setImageColor_1 ((this OpenGLConfiguration) _imageColor)
  (declare (ignorable this _imageColor))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_imageColor) _imageColor))))

    
(unless (fboundp 'jm_getImageColor_0) (defgeneric jm_getImageColor_0 (this)))
(defmethod jm_getImageColor_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_imageColor)))))

    
(unless (fboundp 'jm_setColor_1) (defgeneric jm_setColor_1 (this p1)))
(defmethod jm_setColor_1 ((this OpenGLConfiguration) _color)
  (declare (ignorable this _color))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_color) _color))))

    
(unless (fboundp 'jm_getColor_0) (defgeneric jm_getColor_0 (this)))
(defmethod jm_getColor_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_color)))))

    
(unless (fboundp 'jm_setVersionSelector_1) (defgeneric jm_setVersionSelector_1 (this p1)))
(defmethod jm_setVersionSelector_1 ((this OpenGLConfiguration) _versionSelector)
  (declare (ignorable this _versionSelector))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_versionSelector) _versionSelector))))

    
(unless (fboundp 'jm_getVersionSelector_0) (defgeneric jm_getVersionSelector_0 (this)))
(defmethod jm_getVersionSelector_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_versionSelector)))))

    
(unless (fboundp 'jm_setType_1) (defgeneric jm_setType_1 (this p1)))
(defmethod jm_setType_1 ((this OpenGLConfiguration) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_type) _type))))

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_type)))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this OpenGLConfiguration))
  (declare (ignorable this))
  (let (_stringBuffer _stringUtil)
  (declare (ignorable _stringBuffer _stringUtil))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (setf _stringUtil (StringUtil.jm_getInstance_0))
        (jm_append_1 _stringBuffer " isOpenGL: ")
        (jm_appendboolean_1 _stringBuffer (jm_isOpenGL_0 this))
        (jm_append_1 _stringBuffer " VersionSelector: ")
        (jm_append_1 _stringBuffer (jm_toString_1 _stringUtil (jm_getVersionSelector_0 this)))
        (jm_append_1 _stringBuffer " Type: ")
        (jm_append_1 _stringBuffer (jm_toString_1 _stringUtil (jm_getType_0 this)))
        (jm_append_1 _stringBuffer " Image Color: ")
        (jm_append_1 _stringBuffer (jm_toString_1 _stringUtil (jm_getImageColor_0 this)))
        (jm_append_1 _stringBuffer " Color: ")
        (jm_append_1 _stringBuffer (jm_toString_1 _stringUtil (jm_getColor_0 this)))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "OpenGLConfiguration" "org.allbinary.graphics.opengles")

