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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellPathHistoryInfo (JObject)
  ((f_previousGeographicMapCellPosition :initform nil)
   (f_previousOnPathGeographicMapCellPosition :initform nil)
   (f_nextUnvisitedOnPathGeographicMapCellPosition :initform nil)
   (f_nextOnPathGeographicMapCellPosition :initform nil)
   (f_nextChosenOnPathGeographicMapCellPosition :initform nil)))

(defun GeographicMapCellPathHistoryInfo.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPathHistoryInfo)))
    (GeographicMapCellPathHistoryInfo.jinit_0 this)
    this))

(defun GeographicMapCellPathHistoryInfo.jinit_0 (this)
    (setf (slot-value this 'f_previousGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_previousOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_nextUnvisitedOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_nextOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
    (setf (slot-value this 'f_nextChosenOnPathGeographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  this)

    
(unless (fboundp 'jm_getPreviousGeographicMapCellPosition_0) (defgeneric jm_getPreviousGeographicMapCellPosition_0 (this)))
(defmethod jm_getPreviousGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_previousGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setPreviousGeographicMapCellPosition_1) (defgeneric jm_setPreviousGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setPreviousGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) _previousGeographicMapCellPosition)
  (declare (ignorable this _previousGeographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_previousGeographicMapCellPosition) _previousGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getPreviousOnPathGeographicMapCellPosition_0) (defgeneric jm_getPreviousOnPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getPreviousOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_previousOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setPreviousOnPathGeographicMapCellPosition_1) (defgeneric jm_setPreviousOnPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setPreviousOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) _previousOnPathGeographicMapCellPosition)
  (declare (ignorable this _previousOnPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_previousOnPathGeographicMapCellPosition) _previousOnPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getNextUnvisitedOnPathGeographicMapCellPosition_0) (defgeneric jm_getNextUnvisitedOnPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextUnvisitedOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_nextUnvisitedOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setNextUnvisitedOnPathGeographicMapCellPosition_1) (defgeneric jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setNextUnvisitedOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) _nextUnvisitedOnPathGeographicMapCellPosition)
  (declare (ignorable this _nextUnvisitedOnPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_nextUnvisitedOnPathGeographicMapCellPosition) _nextUnvisitedOnPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getNextOnPathGeographicMapCellPosition_0) (defgeneric jm_getNextOnPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_nextOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setNextOnPathGeographicMapCellPosition_1) (defgeneric jm_setNextOnPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setNextOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) _nextOnPathGeographicMapCellPosition)
  (declare (ignorable this _nextOnPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_nextOnPathGeographicMapCellPosition) _nextOnPathGeographicMapCellPosition))))

    
(unless (fboundp 'jm_getNextChosenOnPathGeographicMapCellPosition_0) (defgeneric jm_getNextChosenOnPathGeographicMapCellPosition_0 (this)))
(defmethod jm_getNextChosenOnPathGeographicMapCellPosition_0 ((this GeographicMapCellPathHistoryInfo))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_nextChosenOnPathGeographicMapCellPosition)))))

    
(unless (fboundp 'jm_setNextChosenOnPathGeographicMapCellPosition_1) (defgeneric jm_setNextChosenOnPathGeographicMapCellPosition_1 (this p1)))
(defmethod jm_setNextChosenOnPathGeographicMapCellPosition_1 ((this GeographicMapCellPathHistoryInfo) _nextChosenOnPathGeographicMapCellPosition)
  (declare (ignorable this _nextChosenOnPathGeographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_nextChosenOnPathGeographicMapCellPosition) _nextChosenOnPathGeographicMapCellPosition))))


(JR.classPackage "GeographicMapCellPathHistoryInfo" "org.allbinary.media.graphics.geography.pathfinding")

