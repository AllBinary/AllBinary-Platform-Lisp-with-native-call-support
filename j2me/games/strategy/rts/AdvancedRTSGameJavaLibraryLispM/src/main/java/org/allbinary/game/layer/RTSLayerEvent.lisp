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

(defclass RTSLayerEvent (AllBinaryEventObject)
  ((f_rtsLayer :initform nil)))

    
(defun RTSLayerEvent.jnew_1 (_rtsLayer)
  (declare (ignorable _rtsLayer))
  (let ((this (make-instance 'RTSLayerEvent)))
    (RTSLayerEvent.jinit_1 this _rtsLayer)
    this))

(defun RTSLayerEvent.jinit_1 (this _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this _rtsLayer)
    (setf (slot-value this 'f_rtsLayer) (NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER)) nil)))
  this)

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this RTSLayerEvent))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (JR.unescape "RTSLayerEvent: \\n"))
        (jm_append_1 _stringBuffer "RTSLayer: ")
        (jm_append_1 _stringBuffer (jm_toString_0 (jm_getRtsLayer_0 this)))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))

    
(unless (fboundp 'jm_getRtsLayer_0) (defgeneric jm_getRtsLayer_0 (this)))
(defmethod jm_getRtsLayer_0 ((this RTSLayerEvent))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_rtsLayer)))))

    
(unless (fboundp 'jm_setRtsLayer_1) (defgeneric jm_setRtsLayer_1 (this p1)))
(defmethod jm_setRtsLayer_1 ((this RTSLayerEvent) _rtsLayer)
  (declare (ignorable this _rtsLayer))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_rtsLayer) _rtsLayer))))
(JR.inheritStatics "RTSLayerEvent" "AllBinaryEventObject")


(JR.classPackage "RTSLayerEvent" "org.allbinary.game.layer")

