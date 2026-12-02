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
;;;; package org.allbinary.media.audio

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

;J2SEMediaMIDPMinimalJavaLibrary
(defclass AllBinaryMediaManager (JObject)
  ())

(defvar AllBinaryMediaManager.jcell_THIS :jnone)
(defun AllBinaryMediaManager.jstatic_THIS ()
  (when (eq AllBinaryMediaManager.jcell_THIS :jnone) (setf AllBinaryMediaManager.jcell_THIS "AllBinaryMediaManagerPC"))
  AllBinaryMediaManager.jcell_THIS)
(defun (setf AllBinaryMediaManager.jstatic_THIS) (value) (setf AllBinaryMediaManager.jcell_THIS value))

(defvar AllBinaryMediaManager.jcell_CREATE_PLAYER :jnone)
(defun AllBinaryMediaManager.jstatic_CREATE_PLAYER ()
  (when (eq AllBinaryMediaManager.jcell_CREATE_PLAYER :jnone) (setf AllBinaryMediaManager.jcell_CREATE_PLAYER "createPlayer"))
  AllBinaryMediaManager.jcell_CREATE_PLAYER)
(defun (setf AllBinaryMediaManager.jstatic_CREATE_PLAYER) (value) (setf AllBinaryMediaManager.jcell_CREATE_PLAYER value))

    
(defun AllBinaryMediaManager.jnew_0 ()
  (let ((this (make-instance 'AllBinaryMediaManager)))
    (AllBinaryMediaManager.jinit_0 this)
    this))

(defun AllBinaryMediaManager.jinit_0 (this)
  (declare (ignorable this))
  (let ()
    (block jreturn nil))
  this)

    
(defun AllBinaryMediaManager.jm_isMuted_0 ()
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(defun AllBinaryMediaManager.jm_setMuted_1 (_aMuted)
  (declare (ignorable _aMuted))
  (let ()
    (block jreturn nil)))

    
(defun AllBinaryMediaManager.jm_update_0 ()
  (let ()
    (block jreturn
        (return-from jreturn t))))

    
(defun AllBinaryMediaManager.jm_init_1 (_soundsFactoryInterface)
  (declare (ignorable _soundsFactoryInterface))
  (let (_logUtil _commonString)
  (declare (ignorable _logUtil _commonString))
    (block jreturn
        (setf _logUtil (LogUtil.jm_getInstance_0))
        (setf _commonString (CommonStrings.jm_getInstance_0))
        (jm_putF_3 _logUtil (slot-value _commonString 'f_START) (AllBinaryMediaManager.jstatic_THIS) (slot-value _commonString 'f_INIT))
        (jm_addNormalPortion_2 (ProgressCanvasFactory.jm_getInstance_0) 50 "Media Manager")
        (jm_init_0 (Sounds.jnew_1 _soundsFactoryInterface)))))

    
(defun AllBinaryMediaManager.jm_shutdown_1 (_soundsFactoryInterface)
  (declare (ignorable _soundsFactoryInterface))
  (let ()
    (block jreturn
        (jm_stopAll_0 (Sounds.jnew_1 _soundsFactoryInterface))
        (jm_closeAll_0 (Sounds.jnew_1 _soundsFactoryInterface))
        (jm_gc_0 (TsUtil.jm_getInstance_0)))))

    
(defun AllBinaryMediaManager.jm_createPlayer_1 (_resource)
  (declare (ignorable _resource))
  (let (_inputStream _bufferedInputStream _logUtil _commonString)
  (declare (ignorable _inputStream _bufferedInputStream _logUtil _commonString))
    (block jreturn
        (if (JR.startsWith _resource (Manager.jstatic_TONE_DEVICE_LOCATOR))
            (progn
            (return-from jreturn (AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (ByteArrayInputStream.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)) (jm_getName_0 (slot-value (AudioContentTypeDataFactory.jm_getInstance_0) 'f_MIME_AUDIO_TONE)))))
            (if (jm_isFeature_1 (Features.jm_getInstance_0) (slot-value (GameFeatureFactory.jm_getInstance_0) 'f_SOUND))
            (progn
            (handler-case (progn
                (setf _inputStream (jm_getResourceAsStream_1 (ResourceUtil.jm_getInstance_0) _resource))
                (setf _bufferedInputStream (BufferedInputStream.jnew_1 _inputStream))
                (return-from jreturn (PCClipWavPlayer.jnew_1 _bufferedInputStream)))
                (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                (setf _logUtil (LogUtil.jm_getInstance_0))
                (setf _commonString (CommonStrings.jm_getInstance_0))
                (jm_put_4 _logUtil (slot-value _commonString 'f_EXCEPTION) (AllBinaryMediaManager.jstatic_THIS) (AllBinaryMediaManager.jstatic_CREATE_PLAYER) _e)
                (return-from jreturn (NoPlayer.jstatic_NO_PLAYER))))))
            (progn
            (return-from jreturn (NoPlayer.jstatic_NO_PLAYER))))))))

    
(defun AllBinaryMediaManager.jm_createPlayerFromInputStream_2 (_stream _type)
  (declare (ignorable _stream _type))
  (let ()
    (block jreturn
        (JR.throw (MediaException.jnew_1 "No Impl")))))

    
(defun AllBinaryMediaManager.jm_playTone_3 (_frequency _time _volume)
  (declare (ignorable _frequency _time _volume))
  (let ()
    (block jreturn
        (JR.throw (MediaException.jnew_1 "No Impl")))))

    
(defun AllBinaryMediaManager.jm_isInitialized_0 ()
  (let ()
    (block jreturn
        (return-from jreturn t))))


(JR.classPackage "AllBinaryMediaManager" "org.allbinary.media.audio")

