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
;;;; package org.allbinary.media.graphics.geography.map.event

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPositionEventListenerInterface (JObject)
  ())

(defun GeographicMapCellPositionEventListenerInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionEventListenerInterface)))
    (GeographicMapCellPositionEventListenerInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionEventListenerInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_onGeographicMapCellPositionEvent_1) (defgeneric jm_onGeographicMapCellPositionEvent_1 (this p1)))
(defmethod jm_onGeographicMapCellPositionEvent_1 ((this GeographicMapCellPositionEventListenerInterface) _geographicMapCellPositionEvent)
  (declare (ignorable this _geographicMapCellPositionEvent))
  (error (JR.newException "AbstractMethodError" "onGeographicMapCellPositionEvent")))

    
(unless (fboundp 'jm_onRemoveGeographicMapCellPositionEvent_1) (defgeneric jm_onRemoveGeographicMapCellPositionEvent_1 (this p1)))
(defmethod jm_onRemoveGeographicMapCellPositionEvent_1 ((this GeographicMapCellPositionEventListenerInterface) _geographicMapCellPositionEvent)
  (declare (ignorable this _geographicMapCellPositionEvent))
  (error (JR.newException "AbstractMethodError" "onRemoveGeographicMapCellPositionEvent")))
(JR.inheritStatics "GeographicMapCellPositionEventListenerInterface" "EventListenerInterface")


(JR.classPackage "GeographicMapCellPositionEventListenerInterface" "org.allbinary.media.graphics.geography.map.event")

