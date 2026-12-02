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
(defclass PathFinderGraphHackVisitor (BasePathFinderGraphVisitor)
  ())

    
(defun PathFinderGraphHackVisitor.jnew_4 (_geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
  (let ((this (make-instance 'PathFinderGraphHackVisitor)))
    (PathFinderGraphHackVisitor.jinit_4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
    this))

(defun PathFinderGraphHackVisitor.jinit_4 (this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight)
  (declare (ignorable this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight))
  (let ()
    (block jreturn
        (progn (JR.superInit "BasePathFinderGraphVisitor" 4 this _geographicMapInterface _edgeMinimum _minPathWeight _maxPathWeight) nil)))
  this)

    
(unless (fboundp 'jm_visit_3) (defgeneric jm_visit_3 (this p1 p2 p3)))
(defmethod jm_visit_3 ((this PathFinderGraphHackVisitor) _graph _startPathFindingNodeList _endPathFindingNodeList)
  (declare (ignorable this _graph _startPathFindingNodeList _endPathFindingNodeList))
  (let ()
    (block jreturn
        (jm_fixStart_2 this _graph _startPathFindingNodeList)
        (jm_fixEnd_2 this _graph _endPathFindingNodeList)
        (jm_fixOverPassEdges_1 this _graph))))

    
(unless (fboundp 'jm_fixStart_2) (defgeneric jm_fixStart_2 (this p1 p2)))
(defmethod jm_fixStart_2 ((this PathFinderGraphHackVisitor) _graph _startPathFindingNodeList)
  (declare (ignorable this _graph _startPathFindingNodeList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_fixEnd_2) (defgeneric jm_fixEnd_2 (this p1 p2)))
(defmethod jm_fixEnd_2 ((this PathFinderGraphHackVisitor) _graph _endPathFindingNodeList)
  (declare (ignorable this _graph _endPathFindingNodeList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_fixOverPassEdges_1) (defgeneric jm_fixOverPassEdges_1 (this p1)))
(defmethod jm_fixOverPassEdges_1 ((this PathFinderGraphHackVisitor) _graph)
  (declare (ignorable this _graph))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_fixPath_3) (defgeneric jm_fixPath_3 (this p1 p2 p3)))
(defmethod jm_fixPath_3 ((this PathFinderGraphHackVisitor) _startPathFindingNodeList _endPathFindingNodeList _pathList)
  (declare (ignorable this _startPathFindingNodeList _endPathFindingNodeList _pathList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_removeOverPassEdges_1) (defgeneric jm_removeOverPassEdges_1 (this p1)))
(defmethod jm_removeOverPassEdges_1 ((this PathFinderGraphHackVisitor) _pathList)
  (declare (ignorable this _pathList))
  (let ()
    (block jreturn nil)))

    
(unless (fboundp 'jm_isValid_1) (defgeneric jm_isValid_1 (this p1)))
(defmethod jm_isValid_1 ((this PathFinderGraphHackVisitor) _graphPath)
  (declare (ignorable this _graphPath))
  (let ()
    (block jreturn
        (return-from jreturn nil))))
(JR.inheritStatics "PathFinderGraphHackVisitor" "BasePathFinderGraphVisitor")


(JR.classPackage "PathFinderGraphHackVisitor" "org.allbinary.game.media.graphics.geography.map.racetrack")

