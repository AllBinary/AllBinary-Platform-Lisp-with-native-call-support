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

(defclass GeographicMapCellPositionEvent (AllBinaryEventObject)
  ((f_geographicMapCellPosition :initform nil)))

    
(defun GeographicMapCellPositionEvent.jnew_2 (_anyType _geographicMapCellPosition)
  (declare (ignorable _anyType _geographicMapCellPosition))
  (let ((this (make-instance 'GeographicMapCellPositionEvent)))
    (GeographicMapCellPositionEvent.jinit_2 this _anyType _geographicMapCellPosition)
    this))

(defun GeographicMapCellPositionEvent.jinit_2 (this _anyType _geographicMapCellPosition)
  (declare (ignorable this _anyType _geographicMapCellPosition))
  (let ()
    (block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this _anyType)
    (setf (slot-value this 'f_geographicMapCellPosition) (slot-value (CellPositionFactory.jm_getInstance_0) 'f_NONE)) nil)
        (setf (slot-value this 'f_geographicMapCellPosition) _geographicMapCellPosition)))
  this)

    
(unless (fboundp 'jm_init_1) (defgeneric jm_init_1 (this p1)))
(defmethod jm_init_1 ((this GeographicMapCellPositionEvent) _anyType)
  (declare (ignorable this _anyType))
  (let ()
    (block jreturn
        (jm_setSource_1 this _anyType))))

    
(unless (fboundp 'jm_setGeographicMapCellPosition_1) (defgeneric jm_setGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setGeographicMapCellPosition_1 ((this GeographicMapCellPositionEvent) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapCellPosition) _geographicMapCellPosition))))

    
(unless (fboundp 'jm_getGeographicMapCellPosition_0) (defgeneric jm_getGeographicMapCellPosition_0 (this)))
(defmethod jm_getGeographicMapCellPosition_0 ((this GeographicMapCellPositionEvent))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapCellPosition)))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this GeographicMapCellPositionEvent))
  (declare (ignorable this))
  (let (_stringBuffer)
  (declare (ignorable _stringBuffer))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer "CellPositionEvent: ")
        (jm_append_1 _stringBuffer (JR.unescape "\\nGeographicMapCellPosition: "))
        (jm_append_1 _stringBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getGeographicMapCellPosition_0 this)))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))
(JR.inheritStatics "GeographicMapCellPositionEvent" "AllBinaryEventObject")


(JR.classPackage "GeographicMapCellPositionEvent" "org.allbinary.media.graphics.geography.map.event")

