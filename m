Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314275;
	b=Rkujo2HM7+8ZeWtMPitCNzCjz1pRlEH3xuUfoh87FxqT1ChJOhiPu7/A4Big8kkDGdoQ
	 R64UJ7LWQqHZgm44uv3+MjX8QnmFEsezgUfROv4/AdQ0HTZ1R7S5x45wPMP5Gpr6SsPML
	 Cic0vn3oEafV4URGYXlwYCzT86kzs2d8KFe1yleiAAA6J0dCiz0oa67Omw81/hpoY7Qk2
	 hUe5IUz1QYgOf8ERQcKGlOy2H7Rx9FIxsMvFJ/loAiIXtbCVTjZ5MGkAs8bgk1BqoS1kr
	 fu21A5MSoppDGPspMT6xbNap4nNfU+Cs/JupiBSFQk9511hnX4miMByMyjXcNeKH+0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
	b=zh3DL+SKzaYsVe6Ip1vW4c4EsdgqklGMr9nYIsY7t5w+ux0/O7kSAHVLuU+aqNWLGKwE
	 F8vumhx3Ra3pcRFux6/iixeht0BcrfXRNeCtRmASwpBumsAgDCs/vrAKBu14bINy9UY+S
	 i1YvrPYGRISOoUv+fsly8tUSfgb58ThMUoonRbTBBTxdWnylbThu7yGBjbZBAnOghONcW
	 fsXOK4BrjzB6dFTvE99MP1i5O1f8hW6n1zU/NL252uy9bpaTPmjBuAegpmFfx0SaHvXqu
	 yTlVB8NGR0PaosM7QBhfsylwJmf15UEMpIZTtP4UNEZKsZwJL9NXFkQO1DXIZdH4/aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWi+0Nzs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjKGLDKu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873AC606A330
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873AC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWi+0Nzs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XjKGLDKu
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmJnk3444731
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 16:11:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=; b=LWi+0NzsjTHXdzsp
	0crMLkjqXvdP2mJ6CdBLJo6uc/LVEBSUdbBJ7RaDHHy5akWMTMG7aF3F2eapcZb6
	sM1ABV/lepL0LrUecSeviRi8VoPVnnTgBjKUPtgoADRDDxUEQJ+3rX6dDTvjfg/l
	MXB/TVBCHdqw/fuZuuaPAa4ZCjUsZqbmyawgzlD1RQfbvtnVxS3/XPuGnPCz4/dZ
	iGU3apEJV9YHM1uviSqGPxAh+1ZQl6e0W+bM+tbjSGdsDolo+jPS1tS5KhRQWkNl
	hXpKJyiEcl5th/RY4cf5ZgCRlYU8Dg6kUua///zXCNtcrJRktQ3D249bqaPF4Nxl
	y41ZZw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28gaqm2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:11:13 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8c5408e418bso10608266b3a.0
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314273; x=1796919073; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
        b=XjKGLDKuWCQPWvWipDNCKzfOQRcsYoC07JsJezb9hOLGojC6JP7Af8cwkShzzxAYhl
         SwCd4VscZ5TGo2fFDKPwCgLxdI7OrsMS6hDl08OjHXTA1uwWVstupzlTVq77CvuGrUyl
         wcopAur0H3KkhFLw1BXQjCIV3ixFN/j6P0Upltsam7drlL1nKm5IjBGRgP4Ai5hXEL2M
         /gbERjcupiCUfjHaN7qObhEg+0XrUQbyJXfGBcOj8kM3pLg+ga2KI7XjSpy074RWRinG
         kQW2iQcKN1KT+kQ4PnPLKsCyVOYG4472jLDypiRhWkFv6rwf4Ocbfu5CUzxZwEu7Vn/D
         Ljzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314273; x=1796919073;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J5/OyXwJhXU4yZP/4FKYoLeC3OCOKokXIX2VsrAEeA0=;
        b=mz5LZu/UcyPnw9FUGSU0+k7sm02Du/Z9UzQNyNC4th4gtHRTdvRITNODpUNx52Wwn2
         P//Ug9HDk3JxFr44Ee57m0VYJRreeFIEU3V1RhbKoUrloJzpyrE4ZYUZKPpTQZVp0QxV
         xJ7mNpM/tt+KYx3KeJrc72Ker9PY7igjh/5sMwVqY0lB4XCrytX32x7/xyCklbUesIiK
         2B2hJohGSQkGV2scMkswyUuJkJldDi75N0w0Pog27myt1lKyVGUKHyebFr+t1LW/1+pV
         iLLKdF8xouWEVnauFGJb25EIEqnuvUpVE5CHfFdeJC8z7TFR7w6E15mEqDILONmO0ZvW
         88jQ==
X-Forwarded-Encrypted: i=1; AL+hErFlPu6pdiPwcnSC9GYA7MsDPLMZJVmJIIKDGYD6G9dBS/Yx/0twhyxsRVa3FJWzJhwYy+weKqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xjPw1F30IY/Mhgx88Z+qg97RhARgGP+2UnWgSQUt1iV7EdWKD
	msl52jZE24T7j0OowrwLkL7OTyaJKq4VwHMw3mPW9HGAfAbud3bMT35J7rGNln/2odoqQmgi1m7
	92Zjg9MBk0v5Lon1hQ+DrNJaO1rQaTykIT5JKI0UKUzzcv0ws8RJBROF3rUs=
X-Gm-Gg: AZFdTZeefHSmlwikaZLxNrhg6r1CiZxM1lyG6K23Y7JwRvduKnwySI5KD4NSsSYIv/Y
	NOIDO2htr/0gHZpEObgKb2pTz9zT8W3cJYVrRQIDTc78Cj1sWbOl+Ow2YrWz0bWk33+ib9GTeHk
	GeYmnq4dqXW9Pili+FH7YFxEOJL0ChGppnb5P3u74nmK8R0XllPzr3EDhiJVWtbEsorwQsiOS6v
	lAX4RMT3cAsFIGHHj/nsScytotROM1DJwiTI0gu2wBx/HzukmkBbnHkzo5/rLiUrWsZVZkysCR0
	/vzF18oJnoLSGLtPF7L4i1KOQXLgOasj23LlX2+BIPq+TgFYrjGaefnM0ZC7rcZNmla2cAkZmvh
	UZzO85AHRHmtTkxxDSHGPRFS3DDgbv+QaC2vjKWWVYyQptNOvd+CQzLd7V8wRBTBrzPYtBxhjk/
	yNhbhoZ54rsg==
X-Received: by 2002:a05:6a21:3d8a:b0:414:4676:3c1e with SMTP id adf61e73a8af0-4144676430emr1756190637.10.1796314273194;
        Thu, 03 Dec 2026 08:11:13 -0800 (PST)
X-Received: by 2002:a05:6a21:3d8a:b0:414:4676:3c1e with SMTP id adf61e73a8af0-4144676430emr1756160637.10.1796314272694;
        Thu, 03 Dec 2026 08:11:12 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:12 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:52 +0530
Subject: [PATCH net-next 1/3] dmaengine: qcom: bam_dma: report residue for
 completed RX transfers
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-1-abc2e80a03af@oss.qualcomm.com>
References: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
In-Reply-To: <20261203-qcom-bam-dmux-qmap-v1-0-abc2e80a03af@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
        Stephan Gerhold <stephan@gerhold.net>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>,
        Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=3886;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=fYAAcBi+Z6SvFY2c3nMCt8os8jqSaMG7n3OFqJumk1c=;
 b=A7NkIndquwDH8+iFLYXa1aBRhz5o6UsI1cRIIZCVubRpErXh6Rz5C0cYMMqj5LEp/tpOTNmw2
 EGZyUnEMgriCYhtHsZv2qdkAQVltrENSgWDTm6ZuA63jCiG8IEs1ZLJ
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Proofpoint-ORIG-GUID: -2OR9ut9IQVC2cikvh0sFhFtRP0Y_Kwi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXzfYFSyu+FlNq
 S+dO6BGuQbvE7m+CUV1fJzcqEcewwCcQZqR1HJTWt0yqY5sZ5Mh9AePXJeRetV6Bsr4N53yj+rA
 IeBlnwDXak5ck3MzFWGmp43XiLb6Ud0hzemnjBiFrCliv7tKNH/ZsWyfqGu87TO0lhOyZ6O4BDl
 WUkto6seEG5SeBqb8i3DFfXeYrZnUqSxy0DLkQIxn+pVgL/irtbAxm8iuJ9IUQudK05KlPlB9IN
 BlLowYaYH7ATtWzenis3wWiO5nyBt7K+w0fshRW0b8vJsvXk3GLV+AJSOqXySXckMq6/mHhakRS
 f2n2YcXC/SgHbj5nsYYalezaNluqX7/eszljtDLzUWkIMFDAXJwbYiZ3Td0I65nehUrYNijZqA/
 c64x86lsHq0YqFrk3oJH26J4x7TkXdAOqulB7U845ClWzDAtrMBNDLEYbt0Q6d0BITwAZpVZj8P
 PDGzU0pFayMAxJPlrDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXydHvSQWh0Dwc
 B+7ZN04kV3knhk8S1Wyo9L/SDKkoFbHLykgLThmlUiVvaFGeYpCg7mbFq7VvStiWpkG1+0lZJyo
 eVJU5V93wLgd2eC6ebIAriZ3X9PVMzo=
X-Proofpoint-GUID: -2OR9ut9IQVC2cikvh0sFhFtRP0Y_Kwi
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1194a1 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=BUDnAa_mTI4vAE2gg9EA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030064

For device-to-memory transfers, the BAM writes the number of bytes it
transferred back into the size field of each completed descriptor in the
FIFO. The driver ignores this and always reports a residue of zero, so
clients cannot tell how much data was received.

BAM-DMUX needs this, because the modem can send packets whose length is
only given by the size of the transfer.

Read the written-back sizes when a transfer completes, and report the
unused part of the buffers as residue through callback_result. If the
BAM reports more bytes than were queued, mark the transfer as
DMA_TRANS_WRITE_FAILED. If a descriptor other than the last one is
short, the received data is not contiguous and cannot be described by a
residue, so mark the transfer as DMA_TRANS_ABORTED.

All existing users set the plain callback, which does not receive the
result, so they are not affected.

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/dma/qcom/bam_dma.c | 53 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)

diff --git a/drivers/dma/qcom/bam_dma.c b/drivers/dma/qcom/bam_dma.c
index e62e411dc8f8b24ecb9443b0c7eafb73ecfe8f01..b5d661b9af3df05ebd1ef909dea66a98ba938915 100644
--- a/drivers/dma/qcom/bam_dma.c
+++ b/drivers/dma/qcom/bam_dma.c
@@ -834,6 +834,57 @@ static int bam_resume(struct dma_chan *chan)
 	return 0;
 }
 
+/**
+ * bam_update_rx_result - account for bytes received by completed descriptors
+ * @bchan: bam channel
+ * @async_desc: descriptor whose hardware descriptors have completed
+ *
+ * On a producer pipe the BAM writes the number of bytes it transferred back
+ * into the size field of each completed descriptor in the FIFO. Report the
+ * unused part of the buffers as residue, so that clients using
+ * callback_result know how much data was received. Only the last descriptor
+ * of a transfer may be short, otherwise the transfer is marked as aborted.
+ * Clients that rely on the residue should therefore use a single buffer of
+ * at most BAM_FIFO_SIZE bytes per transfer. The residue is undefined if the
+ * result is not DMA_TRANS_NOERROR.
+ */
+static void bam_update_rx_result(struct bam_chan *bchan,
+				 struct bam_async_desc *async_desc)
+{
+	struct bam_desc_hw *fifo = PTR_ALIGN(bchan->fifo_virt,
+					    sizeof(struct bam_desc_hw));
+	u32 i;
+
+	if (async_desc->dir != DMA_DEV_TO_MEM)
+		return;
+
+	/* Read the written back sizes only after reading BAM_P_SW_OFSTS */
+	dma_rmb();
+
+	for (i = 0; i < async_desc->xfer_len; i++) {
+		u16 expected = le16_to_cpu(async_desc->curr_desc[i].size);
+		u16 received = le16_to_cpu(fifo[(bchan->head + i) %
+						 MAX_DESCRIPTORS].size);
+
+		if (received > expected) {
+			async_desc->vd.tx_result.result = DMA_TRANS_WRITE_FAILED;
+			async_desc->vd.tx_result.residue += expected;
+			continue;
+		}
+
+		/*
+		 * The next descriptor writes from its own address, so a short
+		 * write before the last one leaves a hole in the buffer that
+		 * cannot be described by the residue.
+		 */
+		if (received < expected && i != async_desc->num_desc - 1 &&
+		    async_desc->vd.tx_result.result == DMA_TRANS_NOERROR)
+			async_desc->vd.tx_result.result = DMA_TRANS_ABORTED;
+
+		async_desc->vd.tx_result.residue += expected - received;
+	}
+}
+
 /**
  * process_channel_irqs - processes the channel interrupts
  * @bdev: bam controller
@@ -881,6 +932,8 @@ static u32 process_channel_irqs(struct bam_device *bdev)
 			if (avail < async_desc->xfer_len)
 				break;
 
+			bam_update_rx_result(bchan, async_desc);
+
 			/* manage FIFO */
 			bchan->head += async_desc->xfer_len;
 			bchan->head %= MAX_DESCRIPTORS;

-- 
2.34.1

