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

;1.4.2
(defclass BasePathFinderGraphVisitor (PathFinderGraphVisitorBase)
  ((f_geographicMapInterface :initform nil)
   (f_edgeMinimum :initform 0)
   (f_minPathWeight :initform 0)
   (f_maxPathWeight :initform 0)))

    
(defun BasePathFinderGraphVisitor.jnew_4 (_geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
  (let ((this (make-instance 'BasePathFinderGraphVisitor)))
    (BasePathFinderGraphVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
    this))

(defun BasePathFinderGraphVisitor.jinit_4 (this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
  (JR.superInit "PathFinderGraphVisitorBase" 0 this)
    
    
    
    
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapInterface) _geographicMapInterface)
        (setf (slot-value this 'f_edgeMinimum) _edgeMinimum)
        (setf (slot-value this 'f_minPathWeight) _minPathWeight)
        (setf (slot-value this 'f_maxPathWeight) _maxPathWeight)))
  this)

    
(unless (fboundp 'jm_visit_3) (defgeneric jm_visit_3 (this p1 p2 p3)))
(defmethod jm_visit_3 ((this BasePathFinderGraphVisitor) _graph _startPathFindingNodeList _endPathFindingNodeList)
  (declare (ignorable this _graph _startPathFindingNodeList _endPathFindingNodeList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_fixPath_3) (defgeneric jm_fixPath_3 (this p1 p2 p3)))
(defmethod jm_fixPath_3 ((this BasePathFinderGraphVisitor) _startPathFindingNodeList _endPathFindingNodeList _pathList)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _pathList))
  (let (_startPathFindingNode _index)
  (declare (ignorable _startPathFindingNode _index))
    (block jreturn
        (setf _startPathFindingNode nil)
        (progn
            (setf _index (JR.i32 (- (jm_size_0 _startPathFindingNodeList) 1)))
            (block jbreak (loop while (>= _index 0) do
                (block jcontinue
            (setf _startPathFindingNode (jm_get_1 _startPathFindingNodeList _index))
            (jm_remove_1 _pathList (slot-value _startPathFindingNode 'f_geographicMapCellPosition))
            (jm_addAt_2 _pathList 0 (slot-value _startPathFindingNode 'f_geographicMapCellPosition)))
                (setf _index (JR.i32 (- _index 1)))))))))

    
(unless (fboundp 'jm_isValid_1) (defgeneric jm_isValid_1 (this p1)))
(defmethod jm_isValid_1 ((this BasePathFinderGraphVisitor) _graphPath)
  (declare (ignorable this _graphPath))
  (let ()
    (block jreturn
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getInvalidReason_1) (defgeneric jm_getInvalidReason_1 (this p1)))
(defmethod jm_getInvalidReason_1 ((this BasePathFinderGraphVisitor) _graphPath)
  (declare (ignorable this _graphPath))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))
(JR.inheritStatics "BasePathFinderGraphVisitor" "PathFinderGraphVisitorBase")


(JR.classPackage "BasePathFinderGraphVisitor" "org.allbinary.game.media.graphics.geography.map.racetrack")

