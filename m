Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314281;
	b=DUXQ0wUCalgM5Djw8+VUuJqXcOZ9TQ6M7GC0eNJfNg01qUaxrA/zdGaBP3XojgLzW9BH
	 ahaMyaGRP152VkwNhPExkWW4pAAr2tdW+V4QVcwYIHG9gup7eYcIaGbHr4inQZs1yD0OW
	 tFr4kRtv+a1WJl2jZfqg63s+2i7QgOhgkvtK0rDCn5epbD9SGdY+SMhetBELRNSSIpYE2
	 pu9zDxTo+6ZyTEIpPsKS6s8+KBlaGdzxPcIXnqtauPjfJkcJlIBzl3YJgPFlI+5L/CZmr
	 uSqgTu4un93H97mI3VZRVC0W2GJ89V+Lgs34shjQb3G2pV9u0SFUQIL8LVafmuobHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314281;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
	b=NmvZURWmXzSrgBlNPYOl/27Dv+CjxHy+h9rNyxyEcgnOxdfZ4Ku2WrmnXvpEK+8xmUlt
	 tBkS5DW0g1TIPvelDwFRxMqJM3KVtwrc+9xPo0F1hymVBF1IZRv/r4zOqF4RUdKzlB6fu
	 yJ18j7B3nv00Splfyq+HpmSUPZFoS9N1FJ/IPlfTk512fSSSn0rnlYE8vYvRlDd5M4UKK
	 pYWy9MH5WBPaoFHexjZCFhEAcdEC0LxaHNSPV0Nnv6XUy7uQ0WgJXeoy4C9RpJWf0oMfx
	 LvnD0gruiw1nmEATAr74v0vt451/6C6bxrN24dAdQEBeEPjLYhiq9r1gSLB4v2u4Jfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bguvrBfm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DJTwpHj4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA777606A6A2
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 16:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA777606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bguvrBfm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DJTwpHj4
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FnBse3832289
	for <netdev@vger.kernel.org>; Thu, 3 Dec 2026 16:11:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=; b=bguvrBfmUyKAnUTA
	zQ2CaVcQmRQF8apIJrkp290h35X6+tVy0W5VbX8aqOD+yirTo0LypJBOyS5yEqnH
	k0mo5nmkw1FN9IHBxGMOgHN9A6w/lKCtzMbbRm9SrjrZDGWzXkxo1L6AlyfWkf8D
	fAdbk2vyABWu1hMy5bt8dWLzJly/XljWMffUjv6np69CHSUG+W7KDK0Ui5Nm0tv8
	TBZXp0KZ15f4CboVjT9b7CsORfxoTCMJuXQevFcR2aPA2S0cZnTn2ZtG27FigO8i
	LgM+aiPvhOEp3UiVCw+40+c4j66/vuVkOIHRBnskTRfprzmBhJr6barDGCTZ8nx/
	/Hajyg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42dh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 16:11:19 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-89f84753b43so11582194b3a.1
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 08:11:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796314279; x=1796919079; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
        b=DJTwpHj4xL3O98u7NhHAmTyoH5VMySuj5QaaYMxRo2kmC/jQjlEYj94XVUSIh3Bmzn
         E7gDoSdOYyypJOqSTgRS/0mJzP0trEOqadhyDWefnzX9aWkKdChjZUi2PYHooP+VHheP
         6FiJyth6wiem6/NlmJNXhahvFAX9e4ZwDTY6mjp/LqM+bLSsN/40uQITBivuy3KRd+vT
         5FdZG2bd9D6eUMonrTXGNL+A/VgNg1JDHAnNs4OONWxavll98dLkBvUcUzwSd6s/QA4o
         9WROB1ghd8JycF2eegV+I1noPFVGhUH19JxC7rsax5Oa/kjxbaiB1U3KisCEmLS1ZZ8F
         A/Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796314279; x=1796919079;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9C1dx5iTxPKERrE3O4bGRO87wIEt/A6nPDKhmoSzMvM=;
        b=CFFidw7VJ5ojPHF+qqerw8SuYS7LQ1T2qxsRHoA45VEWYJxWdJYwhBpARbQbrXBvlI
         m+Id77rTkd8Y+LBeorT5Snf2ucIsrYXg0zU+RT1kIfOiT0w56fy99EJtzQpEv4XncEC7
         w6eFBWEAv5T+zkFxwXZhozR7YHM6TOP2z5Rpxq/1s8tQkU9CWDRHbwDjK/EA53H7CsWc
         gX3F5Wt/84um++TXADqjtc3/VUg4YiNvpx4EXFqxBqP9bu5H/rxiHErjxgCJrPqC60lY
         VQMRfht31VjDV6lTfVUA7PdjByZOaCiYy7RJNrirmOwmwdKdmBwC3ytrItLOW5v5Gn+W
         Io5g==
X-Forwarded-Encrypted: i=1; AL+hErHx0nwvPHEFIPjJEArELxbrWK/SNn+9PSNA/Vs9dkUDGI0I9DTPj7Y35KdNUZ9+3vEdEnnpNmA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+E2obZCTd1kmxZpK4g8gYsqhhQqLjsYDDzGiOEQ1sbbVxuHYg
	TwTg4wNBbonq7+6TtLoTMr3P+9lkU4DMNlhGwFOHPKQdFm+EcABVo/eoFnxJTt1aPNPxwPEBYMT
	uRnkikA8zIUN1mhclf5V798L4kAEFDgRufdgepJMFrV+W3/0x8jI6ekmzYMA=
X-Gm-Gg: AZFdTZfRpT1y4G/cmG6assydAE0QG4Bg6th9p4mDMGi9jiBIW1fnh41Xm8vGA8RsT12
	8xrrNd5gGfiWgPDSh5T+uo63/NFq31Bx7nmZD2S6g2fyY2cgd1f3wCnj/+FLNtq/qnJCNEA20l1
	t170zDOa1EWigyGaEuLwC4M3g45wflSUIeef49u1LDjVaPb5LXdOp02aEG7E0DJ/Aur8fXfHo7i
	f746nB8ROMQlJPdCD0O2BGX6SvkLhKmTcTioSobFPsAkndOZgTz+aEnLeVGBnTp12qryJPSoKii
	3yjF1CxsDnuVM/MAZ3uvH7wLHIE2xuv0KBKHCdNoO0YFLa01wx+2JRVSV8GAC/9V9Q9jjBUrIvr
	DB2Oobn/bDR0rnl7ZoRXRjz2Fg2mH+FDLw1g+5yAWNnBX6EYauSHwHWVvo7eJxldSsQfgxt635G
	bKydcoBEHNbw==
X-Received: by 2002:a05:6a00:c1cc:20b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8dcc49f1f37mr1768061b3a.16.1796314278478;
        Thu, 03 Dec 2026 08:11:18 -0800 (PST)
X-Received: by 2002:a05:6a00:c1cc:20b0:8dc:c49f:3fc with SMTP id d2e1a72fcca58-8dcc49f1f37mr1768028b3a.16.1796314277980;
        Thu, 03 Dec 2026 08:11:17 -0800 (PST)
Received: from hu-vishsant-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f726sm25011676b3a.36.2026.12.03.08.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:11:17 -0800 (PST)
From: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 21:40:53 +0530
Subject: [PATCH net-next 2/3] net: wwan: qcom_bam_dmux: use DMA transfer
 size for RX packets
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
Message-Id: <20261203-qcom-bam-dmux-qmap-v1-2-abc2e80a03af@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796314262; l=4729;
 i=vishnu.santhosh@oss.qualcomm.com; s=20251203; h=from:subject:message-id;
 bh=4zJDwPiQ2Y5g0jB3p1Vur9XWQ6cI2I6g8YmKBPD78MA=;
 b=LflvObbr0Y3KzVs1zZITcnqXkz80gBhJqVaO5Q4LkQDDFZnVmhunsDwuurQAwMDMfa6Np5WET
 jva0XafiMQfBsEvOPcgCzTslpn0csYCBksY3ZUovnuUATjV1Y1+vbou
X-Developer-Key: i=vishnu.santhosh@oss.qualcomm.com; a=ed25519;
 pk=G8/AJPecB1feGI7wxArGWGN0PPGQS0GUaD4THQCbdis=
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b1194a7 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=JArnCqfNtgMhqekc5IEA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfXwy6Xj+HV7kx4
 Nmgp3nbW8vzs+3Dei7hCTeKsVtmCULSB4GaUk60druwG8BNR74aJUxxP3F1Yko96K6uydm5ZgHp
 TH0LZAV9msnAUCuItn0m5Nz+rj93doHk9Oi9LDfuwWJatvaNYpzlFG1wdHbJHyjNHgV45vOxrrp
 hJfSuZjXL3ukDSZkREzx5kzrBGNJLimiBy1JxL596QwOU3G3/nlo74teznjzhEVcojtTqGXOJ8W
 UwojJNWkVccfYmHL5ntxc2iwC+863E9B+1Xs2QrLKDgV1b81y8VDOuENFi/HT55ekGDMSQQFQ+A
 qrhT1BqFZKawkWNcNyw+EvRZBoIoxlur5ePnjXPkx6jRLbnnxQCuNhl/lglrni8BQcVLu+z6/Ln
 u86Vkn43Oy/ffHD/qWZThKhRrVajZJQg2RmvmiFO1ekXrVmZOduDnb+wyMqNKbZx0RQu27xjE4n
 FkU78E+ywVCusl0f61w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NCBTYWx0ZWRfX/pnIDfclMClw
 KveHTc5yVBE6YLKX1pWi1+wwYkBhtdBnrAlH0EyXmG21AoNJyMYigoptq3H0v3WPUIheuTTAF6g
 YdaBQ5bUxbekZDjImcGTAu7SOwt4T98=
X-Proofpoint-GUID: EhUKTpdZLzRXMGUoaZfWTcCp_49MHRB4
X-Proofpoint-ORIG-GUID: EhUKTpdZLzRXMGUoaZfWTcCp_49MHRB4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030064

With QMAP, the multiplexing protocol handled by the rmnet driver, the
modem sets the length in the header of DATA packets to 0xffff. This
means that the payload fills the rest of the DMA transfer, which can
hold several QMAP packets. The driver treats 0xffff as a real length
and drops every such packet:

  Data larger than buffer? (65535 > 2040)

Get the number of received bytes from the DMA result, and:

 - drop the buffer if the transfer failed or is shorter than a header
 - take the payload length from the received size if the header says
   0xffff
 - drop packets that claim more data than was received, replacing the
   check against the buffer size, since a transfer cannot be larger
   than the buffer

Co-developed-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Deepak Kumar Singh <deepak.singh@oss.qualcomm.com>
Signed-off-by: Vishnu Santhosh <vishnu.santhosh@oss.qualcomm.com>
---
 drivers/net/wwan/qcom_bam_dmux.c | 38 ++++++++++++++++++++++++++++++--------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wwan/qcom_bam_dmux.c b/drivers/net/wwan/qcom_bam_dmux.c
index e1cc3038a724ee2a3eba4a9d97715f1f5966452d..a7d05b1b8b1230d1d54e9a7abcbc16a16681797e 100644
--- a/drivers/net/wwan/qcom_bam_dmux.c
+++ b/drivers/net/wwan/qcom_bam_dmux.c
@@ -30,6 +30,7 @@
 #define BAM_DMUX_NUM_SKB		32
 
 #define BAM_DMUX_HDR_MAGIC		0x33fc
+#define BAM_DMUX_LEN_FROM_DMA		0xffff
 
 #define BAM_DMUX_AUTOSUSPEND_DELAY	1000
 #define BAM_DMUX_REMOTE_TIMEOUT		msecs_to_jiffies(2000)
@@ -467,7 +468,8 @@ static void bam_dmux_register_netdev_work(struct work_struct *work)
 	}
 }
 
-static void bam_dmux_rx_callback(void *data);
+static void bam_dmux_rx_callback(void *data,
+				 const struct dmaengine_result *result);
 
 static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 {
@@ -482,7 +484,7 @@ static bool bam_dmux_skb_dma_submit_rx(struct bam_dmux_skb_dma *skb_dma)
 		return false;
 	}
 
-	dmaengine_desc_set_callback(desc, bam_dmux_rx_callback, NULL, skb_dma);
+	dmaengine_desc_set_callback(desc, NULL, bam_dmux_rx_callback, skb_dma);
 	dmaengine_submit(desc);
 	return true;
 }
@@ -500,21 +502,23 @@ static bool bam_dmux_skb_dma_queue_rx(struct bam_dmux_skb_dma *skb_dma, gfp_t gf
 	       bam_dmux_skb_dma_submit_rx(skb_dma);
 }
 
-static void bam_dmux_cmd_data(struct bam_dmux_skb_dma *skb_dma)
+static void bam_dmux_cmd_data(struct bam_dmux_skb_dma *skb_dma,
+			      unsigned int rx_len)
 {
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
 	struct net_device *netdev = dmux->netdevs[hdr->ch];
+	unsigned int avail = rx_len - sizeof(*hdr);
 
 	if (!netdev || !netif_running(netdev)) {
 		dev_warn(dmux->dev, "Data for inactive channel %u\n", hdr->ch);
 		return;
 	}
 
-	if (hdr->len > BAM_DMUX_MAX_DATA_SIZE) {
-		dev_err(dmux->dev, "Data larger than buffer? (%u > %u)\n",
-			hdr->len, (u16)BAM_DMUX_MAX_DATA_SIZE);
+	if (hdr->len > avail) {
+		dev_err(dmux->dev, "Data larger than received? (%u > %u)\n",
+			hdr->len, avail);
 		return;
 	}
 
@@ -574,15 +578,29 @@ static void bam_dmux_cmd_close(struct bam_dmux *dmux, struct bam_dmux_hdr *hdr)
 		netif_device_detach(netdev);
 }
 
-static void bam_dmux_rx_callback(void *data)
+static void bam_dmux_rx_callback(void *data,
+				 const struct dmaengine_result *result)
 {
 	struct bam_dmux_skb_dma *skb_dma = data;
 	struct bam_dmux *dmux = skb_dma->dmux;
 	struct sk_buff *skb = skb_dma->skb;
 	struct bam_dmux_hdr *hdr = (struct bam_dmux_hdr *)skb->data;
+	unsigned int rx_len;
 
 	bam_dmux_skb_dma_unmap(skb_dma, DMA_FROM_DEVICE);
 
+	if (result->result != DMA_TRANS_NOERROR || result->residue > skb->len) {
+		dev_err(dmux->dev, "RX DMA failed: %d (residue %u)\n",
+			result->result, result->residue);
+		goto out;
+	}
+
+	rx_len = skb->len - result->residue;
+	if (rx_len < sizeof(*hdr)) {
+		dev_err(dmux->dev, "RX shorter than header: %u\n", rx_len);
+		goto out;
+	}
+
 	if (hdr->magic != BAM_DMUX_HDR_MAGIC) {
 		dev_err(dmux->dev, "Invalid magic in header: %#x\n", hdr->magic);
 		goto out;
@@ -593,9 +611,13 @@ static void bam_dmux_rx_callback(void *data)
 		goto out;
 	}
 
+	/* The remote side may leave it to us to use the DMA transfer size */
+	if (hdr->cmd == BAM_DMUX_CMD_DATA && hdr->len == BAM_DMUX_LEN_FROM_DMA)
+		hdr->len = rx_len - sizeof(*hdr);
+
 	switch (hdr->cmd) {
 	case BAM_DMUX_CMD_DATA:
-		bam_dmux_cmd_data(skb_dma);
+		bam_dmux_cmd_data(skb_dma, rx_len);
 		break;
 	case BAM_DMUX_CMD_OPEN:
 		bam_dmux_cmd_open(dmux, hdr);

-- 
2.34.1

