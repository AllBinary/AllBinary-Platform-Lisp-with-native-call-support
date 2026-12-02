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
;;;; package org.allbinary.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass RaceTrackGeographicMapCellType (GeographicMapCellType)
  ((f_name :initform nil)
   (f_travelCost :initform 0)))

    
(defun RaceTrackGeographicMapCellType.jnew_4 (_name _type _travelCost _reset)
  (declare (ignorable _name _type _travelCost _reset))
  (let ((this (make-instance 'RaceTrackGeographicMapCellType)))
    (RaceTrackGeographicMapCellType.jinit_4 this _name _type _travelCost _reset)
    this))

(defun RaceTrackGeographicMapCellType.jinit_4 (this _name _type _travelCost _reset)
  (declare (ignorable this _name _type _travelCost _reset))
  (let ()
    (block jreturn
        (progn (JR.superInit "GeographicMapCellType" 2 this _type _reset)
    
     nil)
        (setf (slot-value this 'f_name) _name)
        (setf (slot-value this 'f_travelCost) _travelCost)))
  this)

    
(unless (fboundp 'jm_getTravelCost_0) (defgeneric jm_getTravelCost_0 (this)))
(defmethod jm_getTravelCost_0 ((this RaceTrackGeographicMapCellType))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_travelCost)))))
(JR.inheritStatics "RaceTrackGeographicMapCellType" "GeographicMapCellType")


(JR.classPackage "RaceTrackGeographicMapCellType" "org.allbinary.media.graphics.geography.map.racetrack")

