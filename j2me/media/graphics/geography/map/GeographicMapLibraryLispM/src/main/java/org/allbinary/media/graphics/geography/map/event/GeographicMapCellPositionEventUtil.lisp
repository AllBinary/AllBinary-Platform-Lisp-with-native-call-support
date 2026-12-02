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

(defclass GeographicMapCellPositionEventUtil (JObject)
  ((f_geographicMapCellPositionEvent :initform nil)
   (f_geographicMapCellPositionEventHandler :initform nil)))

    
(defun GeographicMapCellPositionEventUtil.jnew_1 (_anyType)
  (declare (ignorable _anyType))
  (let ((this (make-instance 'GeographicMapCellPositionEventUtil)))
    (GeographicMapCellPositionEventUtil.jinit_1 this _anyType)
    this))

(defun GeographicMapCellPositionEventUtil.jinit_1 (this _anyType)
  (declare (ignorable this _anyType))
    
    (setf (slot-value this 'f_geographicMapCellPositionEventHandler) (GeographicMapCellPositionEventHandler.jm_getInstance_0))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapCellPositionEvent) (GeographicMapCellPositionEvent.jnew_2 _anyType (slot-value (CellPositionFactory.jm_getInstance_0) 'f_NONE)))))
  this)

    
(unless (fboundp 'jm_update_1) (defgeneric jm_update_1 (this p1)))
(defmethod jm_update_1 ((this GeographicMapCellPositionEventUtil) _geographicMapCellPositionTracking)
  (declare (ignorable this _geographicMapCellPositionTracking))
  (let ()
    (block jreturn
        (jm_setGeographicMapCellPosition_1 (slot-value this 'f_geographicMapCellPositionEvent) (jm_getCurrentGeographicMapCellPosition_0 _geographicMapCellPositionTracking))
        (jm_fireEvent_1 (slot-value this 'f_geographicMapCellPositionEventHandler) (slot-value this 'f_geographicMapCellPositionEvent)))))

    
(unless (fboundp 'jm_remove_1) (defgeneric jm_remove_1 (this p1)))
(defmethod jm_remove_1 ((this GeographicMapCellPositionEventUtil) _geographicMapCellPositionTracking)
  (declare (ignorable this _geographicMapCellPositionTracking))
  (let ()
    (block jreturn
        (jm_setGeographicMapCellPosition_1 (slot-value this 'f_geographicMapCellPositionEvent) (jm_getCurrentGeographicMapCellPosition_0 _geographicMapCellPositionTracking))
        (jm_fireRemoveEvent_1 (slot-value this 'f_geographicMapCellPositionEventHandler) (slot-value this 'f_geographicMapCellPositionEvent)))))


(JR.classPackage "GeographicMapCellPositionEventUtil" "org.allbinary.media.graphics.geography.map.event")

