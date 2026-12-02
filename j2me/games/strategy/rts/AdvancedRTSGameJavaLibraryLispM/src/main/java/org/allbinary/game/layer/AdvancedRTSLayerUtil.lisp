;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
;;;;  
;;;; By agreeing to this license you and any business entity you represent are 
;;;; legally bound to the AllBinary Open License Version 1 legal agreement. 
;;;;  
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from 
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
;;;;  
;;;; Created By: Travis Berthelot  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.layer

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass AdvancedRTSLayerUtil (JObject)
  ())

(defvar AdvancedRTSLayerUtil.jcell_instance :jnone)
(defun AdvancedRTSLayerUtil.jstatic_instance ()
  (when (eq AdvancedRTSLayerUtil.jcell_instance :jnone) (setf AdvancedRTSLayerUtil.jcell_instance (AdvancedRTSLayerUtil.jnew_0)))
  AdvancedRTSLayerUtil.jcell_instance)
(defun (setf AdvancedRTSLayerUtil.jstatic_instance) (value) (setf AdvancedRTSLayerUtil.jcell_instance value))

(defun AdvancedRTSLayerUtil.jnew_0 ()
  (let ((this (make-instance 'AdvancedRTSLayerUtil)))
    (AdvancedRTSLayerUtil.jinit_0 this)
    this))

(defun AdvancedRTSLayerUtil.jinit_0 (this)
  this)

    
(defun AdvancedRTSLayerUtil.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (AdvancedRTSLayerUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_createFakeRTSLayerHashtable_1) (defgeneric jm_createFakeRTSLayerHashtable_1 (this p1)))
(defmethod jm_createFakeRTSLayerHashtable_1 ((this AdvancedRTSLayerUtil) _baseRaceTrackGeographicMap)
  (declare (ignorable this _baseRaceTrackGeographicMap))
  (let (_hashtable)
  (declare (ignorable _hashtable))
    (block jreturn
        (setf _hashtable (jm_createFakeRTSLayerHashtable_1 (RTSLayerUtil.jm_getInstance_0) _baseRaceTrackGeographicMap))
        (jm_put_2 _hashtable (WorkWaypoint.jstatic_ID) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 50))
        (return-from jreturn _hashtable))))


(JR.classPackage "AdvancedRTSLayerUtil" "org.allbinary.game.layer")

