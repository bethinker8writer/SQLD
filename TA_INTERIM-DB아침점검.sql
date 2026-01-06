
-- ##############################################################
-- 조문검증 aicc_ta.tbta_aly_interim (특정 기간 집계) 점검
-- ##############################################################

@set start_time = '20250902 00:00:00'
@set end_time   = '20250903 00:00:00'

select 
    count(distinct ucid) as "전체건수(총)",

    (select count(distinct ucid)
     from aicc_ta.tbta_aly_interim
     where rescode = 402 
       and rdg_dtm >= ${start_time} 
       and rdg_dtm < ${end_time}
    ) as "대화오류 (402 케이스)",

    (select count(distinct ucid)
     from aicc_ta.tbta_aly_interim
     where rescode = 200 
       and rdg_dtm >= ${start_time} 
       and rdg_dtm < ${end_time}
    ) as "(대화 오류 제외) 정상 처리 (200 success)",

    (select count(distinct ucid)
     from aicc_ta.tbta_aly_interim
     where cstm_result_sntenc_text like '%카드_문의%, 단순_상담%'
       and rdg_dtm >= ${start_time} 
       and rdg_dtm < ${end_time}
    ) as "카드_문의, 단순_상담",

    (select count(distinct ucid)
     from aicc_ta.tbta_aly_interim
     where (inter_log_e_dtm - que_dtm > '00:00:07')
       and rdg_dtm >= ${start_time} 
       and rdg_dtm < ${end_time}
    ) as "처리시간 7초 이상 (건)"

from aicc_ta.tbta_aly_interim
where rdg_dtm >= ${start_time} 
  and rdg_dtm < ${end_time};
