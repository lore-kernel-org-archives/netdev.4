Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932302;
	b=QLVRYe942HUX87ItBSjwlmDVwogYJVFeJHvpWLp2BNipZhfKCPYUqxogp9CTnGmLSK90
	 DIwgV8I3JQRjldPoZiRJZQ36FputeSgyjjr0Hgwcbb3y/VtulsekXo1sYJQKTBRPCCkbf
	 nJYGeU+J1aW1moAnX/lwncFl9g8y6REC1k5uPSJZo+W6FCyfmzBogDyOeb5cSrqo+3YEa
	 ykdZr50HbGP+PdHOlE0kTD1l43iuyoXVjQEIeSZSgzl92q5Ue2kV/RuoaGsuP+QFBOAj6
	 XOE+JSwQrf72KxHa7QJngvIPRhu2vDHlrnOeC+aWLIy+vzcsHTEvcCIiPvblO/1pI/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932302;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
	b=vdBtMCzSWSjdPn4ZqWpnCPdJ4gJfzfoBNY/aI8T0ablmMcmXLRCW/9W6XEICf57fQyP2
	 GVxO2CwClC9DIWVLMfA+N1U1HXUeAzDEHILyyZJ2fOmGBWpQcCeJtfOuMWrYtXpqAMLKa
	 N0D91/8rqmjlZCrR22Y+jJG+EzifRkWyII7fVhSxMTilaR7y+WIRU3Rywk8yKlPNcQGOw
	 o0D8ecuXkiL3sn+iCshr0EX2GCrBGtOvNK1KeNcQb8dsTE0VA0sXp69CDM8s+YK0dPy81
	 JQTUQ2Jg98dpYW8VoqFH1BqeqR61dv5vXVicAxlXpOwWHKT22JcREwb3TVOgMeJUYvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hkf7eZKw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLwm7IZ0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75781606A33D
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75781606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hkf7eZKw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QLwm7IZ0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9BAbe3322336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=; b=Hkf7eZKw4JtRK/th
	eAYIkOBVwtim1OcjycA5rCxP+owd7w2bRWt3x3FNdbgmYUobDd1718b9nem7lsxL
	AW0lCHzBAsAKb8Ua0FuTjH7jluMnzB9erL7MNrmOLZU2hqa75zu7bh9k7QB/T0cH
	YQJN6ChehntSKHP9GJ8A6r41manKr9C+KgaIiOWKyeRH2B8YKYGGR6mFNB6L3OEl
	AfRYXNQHnyMsYCkObsVbSCSC1K3hpqR86lVFTpmbAEVXibpLQzdgUwA3NmnBtRr3
	ZZI2OTEw5nzYo6ApIbblOxFrY11RgHPU7Qkd/KjaIYE2VaIyvYD2W67rklMsmw4s
	nhlGMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq3gec9ye-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 09:38:21 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-953fd87160fso80465685a.3
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 01:38:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797932301; x=1798537101; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
        b=QLwm7IZ0ahLrl9pqI62eAjEiLdXcI8qtiGvRYI8zkcqB44SQNTVBioJIAySCzRUyNt
         KvBcxqdWfpcWQpyIYiDbfn6uy0diyeLnSQkebzuuIUPkmqcw3WElieXZqmNV5aPIIH09
         byt9DksS9EOboZJnQdu0DrP5RPjjFNHtDh9qdcHz5yxqhdIrOuO0OsSd0WEyE9EuuDyg
         N4LLlQgmqZiaq6geYtFd/siFOmgICfBqn4UG378565JhQhHQ1SqBCkbU48mU+vJTYxUv
         9fRDDNCGXbi/NjqmE/JuN7zE7+gsPQPol4DjjjqFG9/8k7UIMPD+YJ6Y1HiL34f503W6
         Wzlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932301; x=1798537101;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fsjd7v4xphPzXJvEq5awB7M8WsCBREPs4Rew3rfm6gk=;
        b=Wb1cVkGGW4lo+d3RLTEd4VrmWe/fXUHzGXbXU5jTN5f/BY3ENUlYXbpzLZBW6GhkAF
         rp1dVV8/T7Pw6yXZ+f8X4qJGkTFfDDa6GLlXYdNO9jJc6Flxp7kkYe+Mtp0buj8rwaop
         aGSRJrb+zqXNuFsp/0p11WEa0oGlvmVO6F+WCC765+uEuQ+wOj44QxBRedjYSwXJ1J+P
         Kdtq9skQpAmukhkUeiPZvcV4Cy6Iyhq9KvBfIbmccd4QNdc9hOWwymEVjoqm5jQgOT19
         qq+BuAUgstQd0o2G3QG5mlubcevUqsOxstbvDYbNAdjhPC5BJ6PIQ8ao92e4LoEzbs/a
         gJjg==
X-Forwarded-Encrypted: i=1; AL+hErFTfp7aDZgiP5jIq+f4JBrnOxcRVIQ0XhW4Ckenu92MfDSnLEvBiSwaZXw/au4yjWc57FgWDiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa3vTCaJOfhI8IglZ6rtgg7+Gnj+uj4kFf0m6DIw6hEqlwvOfH
	O94ZQkwiWraq4Q77EDmRJoxEyEdmDXLZV60q9hV0xOuE/cDmv4fKvIA3lYqB3Q/U847A7GVGfgx
	zO6e/JEZOS2QOByDAU/muWrE4GJSp/Zlr/Um7aiOyhBM18bSl62pYe4W4ONU=
X-Gm-Gg: AZFdTZf1INGsmE3G1HrSVnNY9ns4A6TwoMUgP4W5HHm9JPnb4eP27vltGKxyFEvOqHb
	eEEYxdyR52R8bCy+NXXNQweOPJf4m8dIfAiJhCP0bV6LBIdBte+kk+G9Pl0sRMYrDEmdXFCRscp
	rLBOGZyJYWULDW5sKpQdVkuAq4PHZcW4e7hKoOcZMVTILvxZH538VR7O9+qpGLZU8fdsWHKGj9O
	hNmhOn08uqshWy9nXzJfPubcW5i/T091kLT2BSAczUwqxiizWrlR7C/qnDnueDbqoot6h70yYvD
	ha+8FVVeIEWGAs3GdbEYi+xHgrRPAFDXSBizpYLKACjMeirLntv43SfrANLf3vZJsCFUsBzZO2k
	Cxfiid5L5MxfizK94B6mUVXvOVP9T+xslM9cbTizTBOZinxRn2jLZ5hG0UzYqzompynI1oAvGp7
	7wiRMEeSj0/GahxDIGCeaSp1K9lQcE/4p00qnmkv4pnxQodYRS9Cl1uyDiIf8XQDMm3Sq21sWkB
	TbogLsPI3Jong==
X-Received: by 2002:a05:620a:2a12:b0:951:452b:9282 with SMTP id af79cd13be357-9562b5548bdmr224300185a.20.1797932300745;
        Tue, 22 Dec 2026 01:38:20 -0800 (PST)
X-Received: by 2002:a05:620a:2a12:b0:951:452b:9282 with SMTP id af79cd13be357-9562b5548bdmr224294785a.20.1797932300233;
        Tue, 22 Dec 2026 01:38:20 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efb1526b15sm18183548f8f.0.2026.12.22.01.38.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:38:19 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 10:38:16 +0100
Subject: [PATCH 1/3] rpmsg: qcom_smd: Abort blocked senders on edge removal
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-wwan-fix-remove-abba-v1-1-b46ee0968956@oss.qualcomm.com>
References: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
In-Reply-To: <20261222-wwan-fix-remove-abba-v1-0-b46ee0968956@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        dmaengine@vger.kernel.org, netdev@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.0
X-Proofpoint-ORIG-GUID: 2ILkU9GXsQ04ZUFr317ZK9d5Xdd4HBkw
X-Proofpoint-GUID: 2ILkU9GXsQ04ZUFr317ZK9d5Xdd4HBkw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX70vkqgSzA7fO
 3anOiEvrgdK3KdCyE0gMGL2v221q1l31O/RwqEJMzVMC4Glkn5PvKTPh2ou11cSMTF9dcAmgZSA
 j+VGjiVzfj1VkhEh4bTd4UlF6P2XRWVB8ZcA6bi7jOWRtHPSBWVCY6pIqq+wLa+UqMaLMhCP6+n
 JvFFwxJcSenJ7YvCiptbEghKjuTsWWDyKwz5t8XSMLtvrw1/r61Pqb6E4CQiNSSeuzoskctITf9
 +UVsfKW8xlzSWwGhe0JJS4IhVTCOkZCbepPBSS8a+abanyPBQHF4yYiz+/HW2FopkrlQ+CpvMqc
 w2uyxB9jxULrcpHxfAA7nY0DHaCwH0Ij/giXxkEYUIS9hV9MwBTP29s6OYwY3gff0lfbsoUR8AL
 YQSTLV8HkNIn8nnNQ9rpJuMPLbV4V4vxKliPpTIGG14UxerR94wV8jjQzc86qe+2H7KqNj6surR
 v7EeyKb/F7TRjZ94kiw==
X-Authority-Analysis: v=2.4 cv=RecFmFtv c=1 sm=1 tr=0 ts=6b2a450d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=c92rfblmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=y-jd3142LnJReRIkJPcA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMiBTYWx0ZWRfX8cjxCeMyUSEq
 rRQ97cvw4qCFVvqOro+P9/KzSLKk/dAj60mXFRnTYEgVl46eEh+M8u8w1VtX1LURBThUWcMdTfe
 xmyNkC30QHEnz9nk4IV0WIP51kyd/lI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015
 phishscore=0 impostorscore=0 priorityscore=1501 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220022

qcom_smd_unregister_edge() disables the edge interrupt before removing
the rpmsg devices. A sender blocked in __qcom_smd_send(), waiting for tx
fifo space, relies on that interrupt to be woken up, and so may wait
forever, e.g. if the remote processor crashed with the fifo full.

Clients serializing send and endpoint destruction with a mutex, such as
the wwan core port ops_lock, then deadlock on removal: the sender holds
the lock while waiting for tx space, and the client's remove callback
waits for that lock before it can destroy the endpoint.

Close the channels and wake up any waiting sender before removing the
devices, so that pending and further sends fail with -EPIPE. This also
notifies the remote side, as on a regular channel close.

Fixes: 53e2822e56c7 ("rpmsg: Introduce Qualcomm SMD backend")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-cc872231-49bc-4885-b7bd-483aced6e1f7
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/rpmsg/qcom_smd.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/rpmsg/qcom_smd.c b/drivers/rpmsg/qcom_smd.c
index 7dbe1c6efe41..c6f104cf3f5f 100644
--- a/drivers/rpmsg/qcom_smd.c
+++ b/drivers/rpmsg/qcom_smd.c
@@ -1540,12 +1540,26 @@ static int qcom_smd_remove_device(struct device *dev, void *data)
  */
 void qcom_smd_unregister_edge(struct qcom_smd_edge *edge)
 {
+	struct qcom_smd_channel *channel;
+	unsigned long flags;
 	int ret;
 
 	disable_irq(edge->irq);
 	cancel_work_sync(&edge->scan_work);
 	cancel_work_sync(&edge->state_work);
 
+	/*
+	 * With the interrupt disabled, senders waiting for tx space will never
+	 * be woken up. Close the channels and wake them up, so that they bail
+	 * out instead of blocking the removal of their rpmsg device.
+	 */
+	list_for_each_entry(channel, &edge->channels, list) {
+		spin_lock_irqsave(&channel->tx_lock, flags);
+		qcom_smd_channel_set_state(channel, SMD_CHANNEL_CLOSED);
+		spin_unlock_irqrestore(&channel->tx_lock, flags);
+		wake_up_interruptible_all(&channel->fblockread_event);
+	}
+
 	ret = device_for_each_child(&edge->dev, NULL, qcom_smd_remove_device);
 	if (ret)
 		dev_warn(&edge->dev, "can't remove smd device: %d\n", ret);

-- 
2.53.0

