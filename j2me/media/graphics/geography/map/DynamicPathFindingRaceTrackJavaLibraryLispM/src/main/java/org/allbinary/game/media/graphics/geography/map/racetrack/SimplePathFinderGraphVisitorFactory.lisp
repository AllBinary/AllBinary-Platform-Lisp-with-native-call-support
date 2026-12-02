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
;;;; package org.allbinary.game.media.graphics.geography.map.racetrack

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SimplePathFinderGraphVisitorFactory (PathFinderGraphVisitorFactoryBase)
  ((f_edgeMinimum :initform 0)
   (f_minPathWeight :initform 0)
   (f_maxPathWeight :initform 0)))

    
(defun SimplePathFinderGraphVisitorFactory.jnew_3 (_edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable _edgeMinimum _minPathWeight _maxPathWeight))
  (let ((this (make-instance 'SimplePathFinderGraphVisitorFactory)))
    (SimplePathFinderGraphVisitorFactory.jinit_3 this _edgeMinimum _minPathWeight _maxPathWeight)
    this))

(defun SimplePathFinderGraphVisitorFactory.jinit_3 (this _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable this _edgeMinimum _minPathWeight _maxPathWeight))
  (JR.superInit "PathFinderGraphVisitorFactoryBase" 0 this)
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_edgeMinimum) _edgeMinimum)
        (setf (slot-value this 'f_minPathWeight) _minPathWeight)
        (setf (slot-value this 'f_maxPathWeight) _maxPathWeight)))
  this)

    
(unless (fboundp 'jm_getInstance_1) (defgeneric jm_getInstance_1 (this p1)))
(defmethod jm_getInstance_1 ((this SimplePathFinderGraphVisitorFactory) _geographicMapInterface)
  (declare (ignorable this _geographicMapInterface))
  (let ()
    (block jreturn
        (return-from jreturn (BasePathFinderGraphVisitor.jnew_4 _geographicMapInterface (slot-value this 'f_edgeMinimum) (slot-value this 'f_minPathWeight) (slot-value this 'f_maxPathWeight))))))
(JR.inheritStatics "SimplePathFinderGraphVisitorFactory" "PathFinderGraphVisitorFactoryBase")


(JR.classPackage "SimplePathFinderGraphVisitorFactory" "org.allbinary.game.media.graphics.geography.map.racetrack")

