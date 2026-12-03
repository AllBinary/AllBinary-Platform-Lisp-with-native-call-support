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

(defclass PCClipWavPlayer (BasicPlayer)
  ((f_logUtil :initform nil)
   (f_audioInputStream :initform nil)
   (f_clip :initform nil)))

    
(defun PCClipWavPlayer.jnew_1 (_inputStream)
  (declare (ignorable _inputStream))
  (let ((this (make-instance 'PCClipWavPlayer)))
    (PCClipWavPlayer.jinit_1 this _inputStream)
    this))

(defun PCClipWavPlayer.jinit_1 (this _inputStream)
  (declare (ignorable this _inputStream))
  (JR.superInit "BasicPlayer" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
  (let (_audioInputStream _clip)
  (declare (ignorable _audioInputStream _clip))
    (block jreturn
        (setf _audioInputStream (AudioInputStream.jnew_3 (ByteArrayInputStream.jnew_1 (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_BYTE_ARRAY)) (NullAudioFormat.jstatic_NULL_AUDIO_FORMAT) 0))
        (setf _clip (NullClip.jnew_0))
        (handler-case (progn
            (setf _audioInputStream (AudioSystem.jm_getAudioInputStream_1 _inputStream))
            (setf _clip (jm_create_1 this _audioInputStream))
            (if (null _clip)
                (progn
                (jm_put_4 (slot-value this 'f_logUtil) "Clip was null" this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR) (JR.newException "Exception"))
                (JR.throw (JR.newException "RuntimeException")))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_put_4 (slot-value this 'f_logUtil) (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_CONSTRUCTOR) _e))))
        (setf (slot-value this 'f_audioInputStream) _audioInputStream)
        (setf (slot-value this 'f_clip) _clip)))
  this)

    
(unless (fboundp 'jm_close_0) (defgeneric jm_close_0 (this)))
(defmethod jm_close_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_runTask_1 (MusicThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (handler-case (progn
                    (jm_close2_0 this))
                    (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                    (PreLogUtil.jm_putOE_4 (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_PROCESS) _e))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_close2_0) (defgeneric jm_close2_0 (this)))
(defmethod jm_close2_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_drain_0 (slot-value this 'f_clip))
        (jm_flush_0 (slot-value this 'f_clip))
        (jm_close_0 (slot-value this 'f_clip)))))

    
(unless (fboundp 'jm_getContentType_0) (defgeneric jm_getContentType_0 (this)))
(defmethod jm_getContentType_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_start_0) (defgeneric jm_start_0 (this)))
(defmethod jm_start_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_runTask_1 (MusicThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (handler-case (progn
                    (jm_start2_0 this))
                    (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                    (PreLogUtil.jm_putOE_4 (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_PROCESS) _e))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_start2_0) (defgeneric jm_start2_0 (this)))
(defmethod jm_start2_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_setFramePosition_1 (slot-value this 'f_clip) 0)
        (jm_loop_1 (slot-value this 'f_clip) (jm_getLoopCount_0 this))
        (jm_start_0 (slot-value this 'f_clip))
        (jm_start_0 this))))

    
(unless (fboundp 'jm_create_1) (defgeneric jm_create_1 (this p1)))
(defmethod jm_create_1 ((this PCClipWavPlayer) _audioInputStream)
  (declare (ignorable this _audioInputStream))
  (let (_clip)
  (declare (ignorable _clip))
    (block jreturn
        (setf _clip (AudioSystem.jm_getClip_0))
        (jm_addLineListener_1 _clip this)
        (jm_open_1 _clip _audioInputStream)
        (return-from jreturn _clip))))

    
(unless (fboundp 'jm_stop_0) (defgeneric jm_stop_0 (this)))
(defmethod jm_stop_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_runTask_1 (MusicThreadPool.jm_getInstance_0) (let ((janon (make-instance 'JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (declare (ignorable janonSelf)) 
  (let ()
    (block jreturn
                (handler-case (progn
                    (jm_stop2_0 this))
                    (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
                    (PreLogUtil.jm_putOE_4 (slot-value (slot-value this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (slot-value this 'f_commonStrings) 'f_PROCESS) _e))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_stop2_0) (defgeneric jm_stop2_0 (this)))
(defmethod jm_stop2_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (jm_stop_0 (slot-value this 'f_clip))
        (jm_stop_0 this))))

    
(unless (fboundp 'jm_getControl_1) (defgeneric jm_getControl_1 (this p1)))
(defmethod jm_getControl_1 ((this PCClipWavPlayer) _controlType)
  (declare (ignorable this _controlType))
  (let ()
    (block jreturn
        (return-from jreturn (NullControl.jnew_0)))))

    
(unless (fboundp 'jm_getControls_0) (defgeneric jm_getControls_0 (this)))
(defmethod jm_getControls_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.newArray nil 0)))))

    
(unless (fboundp 'jm_setVolume_2) (defgeneric jm_setVolume_2 (this p1 p2)))
(defmethod jm_setVolume_2 ((this PCClipWavPlayer) _leftVolume _rightVolume)
  (declare (ignorable this _leftVolume _rightVolume))
  (let ()
    (block jreturn
        (jm_setVolumeF_1 this (/ (coerce _leftVolume 'single-float) 100.0f0)))))

    
(unless (fboundp 'jm_getVolume_0) (defgeneric jm_getVolume_0 (this)))
(defmethod jm_getVolume_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let (_masterGainFloatControl)
  (declare (ignorable _masterGainFloatControl))
    (block jreturn
        (setf _masterGainFloatControl (jm_getControl_1 (slot-value this 'f_clip) (slot-value (FloatControl.jstatic_Type) 'f_MASTER_GAIN)))
        (return-from jreturn (coerce (JR.pow 10f0 (/ (jm_getValue_0 _masterGainFloatControl) 20f0)) 'single-float)))))

    
(unless (fboundp 'jm_setVolumeF_1) (defgeneric jm_setVolumeF_1 (this p1)))
(defmethod jm_setVolumeF_1 ((this PCClipWavPlayer) _volume)
  (declare (ignorable this _volume))
  (let (_masterGainFloatControl)
  (declare (ignorable _masterGainFloatControl))
    (block jreturn
        (if (or (< _volume 0f0) (> _volume 1f0))
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat "Volume: " (JR.float _volume))))))
        (setf _masterGainFloatControl (jm_getControl_1 (slot-value this 'f_clip) (slot-value (FloatControl.jstatic_Type) 'f_MASTER_GAIN)))
        (jm_setValue_1 _masterGainFloatControl (* 20f0 (coerce (JR.log10 _volume) 'single-float))))))

    
(unless (fboundp 'jm_getDuration_0) (defgeneric jm_getDuration_0 (this)))
(defmethod jm_getDuration_0 ((this PCClipWavPlayer))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.ldiv (jm_getMicrosecondLength_0 (slot-value this 'f_clip)) 1000)))))

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this PCClipWavPlayer) _event)
  (declare (ignorable this _event))
  (let (_size _listener _index)
  (declare (ignorable _size _listener _index))
    (block jreturn
        (if (jm_equals_1 (jm_getType_0 _event) (slot-value (LineEvent.jstatic_Type) 'f_STOP))
            (progn
            (setf _size (jm_size_0 (slot-value this 'f_listenersList)))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _listener (jm_get_1 (slot-value this 'f_listenersList) _size))
                (jm_playerUpdate_3 _listener this (PlayerListener.jstatic_END_OF_MEDIA) nil))
                    (setf _index (JR.i32 (+ _index 1)))))))))))
(JR.inheritStatics "PCClipWavPlayer" "BasicPlayer")
(JR.inheritStatics "PCClipWavPlayer" "LineListener")


(JR.classPackage "PCClipWavPlayer" "org.allbinary.media.audio")

(defclass JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1 (ARunnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_1)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2 (ARunnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3 (ARunnable) ((jcallbacks :initform #())))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_media_audio_PCClipWavPlayer_3)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

