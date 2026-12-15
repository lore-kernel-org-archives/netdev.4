Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295258;
	b=017ZKntdX3uSNa0BRsyc3K1OMuEjgxYZvZiw5Gs0fm1CV/9CLhFHUTod4koYAImpYvC/
	 T/sADiqy6VUFKsPsPZ4UPwXkcTwsgC+AXdqGwYgnxxlVt0+dUlc2F604tfRyxStaz2BUK
	 9+wKQLqMla84a3ISKLSWlGPMHDPdJ3ykkKkrO1MEXOPWAw+2QYbP3scMImhG1Lks25kNw
	 vc+0269BURjIdHW1i1wGfQGZuZvSqgRAj/R3HlQEb6ljgbCojYL90fHIAlbygnWhVYZ01
	 cEhmH95v3WhvU06BtMv4cz2SSGwUFdMXguT6g+uunl11BZBGuTcDB2zB4tDcSXlHDBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5HF9W2vGg=;
	b=gjqoBvBSb/USN3838HWgQZmtpMlkQMNJW1jfMsB4IxwPmzAa0p40OCQr2fWwYlwR3j3L
	 Eu2dnRrB9d8CPElltBMzJzGH3b2dq/pDDeSaamObfr81FfzmKrkRvPOMl4+qkXmWXK8gg
	 1EZFv8XQt07vtHEZxddltQQEaZgyg2vTKiCPA95aIgA8l3PVnu43Rji5XIu9dWPH4DnpW
	 yIHmVCBw1STSK1waVryRPBe+ax+WfxlD39XTbwHfUywyX0nen8/ueMIQNVVqZfUvuGuEV
	 4ijvStJsriKvtmedHE4CUl8LJXoUky6c0GR8NcSdm6Y06nCHnZoz/Jq6efpBb+9SLiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wh+RszTx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AjSX0z78;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B84B606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B84B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wh+RszTx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AjSX0z78
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6dDF3178972
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:40:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5
	HF9W2vGg=; b=Wh+RszTx6aDnKeCsY89Ty9PDTPAqmgbRTcF5GGycevFqfLVpEkZ
	NQmv1A2R9IW/PSOI227De4hBfkacS/tAUm1vXdsA/yQlS/K+tOFzew9H7a/y4sSg
	GkfHJxnTSwHkdPt52KLmzUXXlbfuv10XBLd9BIWwUmrw50pZQ0zhsibu1te5Tts9
	eEr/mdAh3evgI/r9Le7HEdP6Z4+Ha4+WPYYplWN8SKSf+MhFkRhl7svQfbx+0gp9
	33KZnoWUdYU2bN0Z/jdPpncJl0SLJ4Q5TVN2cekxlMenWjPdYsz7tpy1yYNAsmTk
	VbpEZm3WIZFnEm4iQaq91HJab6SthI1XvHA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jje98b9q4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 00:40:56 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-30bcb065bfdso177590eec.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 16:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797295256; x=1797900056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5HF9W2vGg=;
        b=AjSX0z78cFQIcpde8laWKiWXoDHFcPMcnUYrl/vnFiVsNUwvJA/0YJ9MVb4EX5ejbB
         rtjMIpqvTETOamOab6tp++luRHazsZn35bjtQkMthysNUuBpeWeX8uVmoX5cppa8siSr
         K710QBQlXNXGWxSW2JKOXoJTGXZOKxXDbldJljo9psfzLRMvPYJXJQzjle5bhSNP+1x4
         F3/bWydjVBkdSwYJladLoWbRVlMaLad6gsLmOBTTGK6GzJd0Y8BIaRVHVmii+Js8yZ+E
         MhCxc75kzl7Mtl33SdgwTZFYq5CU+15g0CRH+bMKvDvIKJVQnv4Uygxxh2h9+VqJ4Byl
         Ky7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295256; x=1797900056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WvnRSde4UOU7nKiOemLnL99984U6K7rX5y5HF9W2vGg=;
        b=Epn3re3uuGEx0oY6TJYYyJmj/HPi6Kf4FselE7Ma/BCjYPoWszrFuACQFR0WGYz9Hx
         TDZv9AKM5Ei018dNCq5OV64MqSuWdJiNIIz7NbFu+q4D7cgLL23FkUNDGzNMdG1ql1ET
         FthFNInMwmhhuHTo7bWUl7f29eOW7unfCqTl9TWOeRVU1ITRq6v6X2z03MT+N76oG3+5
         mBGz730+XXuo06tIKVmn6mnspFVAi9EDlUxg3eby6lGfOkB0LD13ILGxitlJlZCOeDh4
         Ug7ayNcBty9MnGKgQXNfdSjTo9e/T896IMOpu2wE3ib+u2kfy8Un0eGEBqFkL+jkyVRQ
         LtCg==
X-Gm-Message-State: AB4q+uETsUiqksP/TiDOt5riJRrAR6vhGVZuEv5q1raIlFvO+2Y7kbpq
	IY9NrRkhVf2itsjdV9+Avws6WXOoIZOyU7z1hSyvTA4gpcZmGCQlKdBnf+BHzSLT2/kSqRcFSG3
	Z1iXHG3wBeRRTIdm5R+cU+V8lj9yupleAHNqXWtCJlAz+MOO1Fk9TLQVE6c8=
X-Gm-Gg: AZFdTZe0CzLiQjAstHNT474IV21x57Bnf6QcVILboiLcxoFPKg9K4ysN0TtLkinEj24
	Q8kmXRe4BDbUokELgojXIfEe1ZQZBHjStPRMU7SS+cm900NBhqAP8kt9/4mFjgC/e5xX5lb/Wyp
	szboewjPqbyC/C5t1nZ5fqFlOTSioUJvTmsa9Slwf/b74fq8j0mEw4DWazY4xlajoDa3FR0KIlQ
	j5fDjdbtsLQZm3nSUrVBkh295BYmxoYzZr5ucPAN8XR8X+tPT7m9PVQAPrmX0FJp0au4F0C/mzh
	Ky40MiIojJIxU4lZjkofPwJQlD8q6X6SqnKg25Wpd/B4m/blSwqlvCE0RFvkGnX4gAh4/yQ9dD8
	En9YSrtjmtV/HL3WVKigh70hKR14kLC9Ub2nTMxhmGXgZ48tilvCKPgmiRkYeNOUSQIf4MbjE6L
	NcDgij4aUqu7O5U+wVMlyIqYVh5T9wGEhuVS12isBPjBeXNhs=
X-Received: by 2002:a05:7300:2144:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a40bc18d9mr600376eec.32.1797295255396;
        Mon, 14 Dec 2026 16:40:55 -0800 (PST)
X-Received: by 2002:a05:7300:2144:b0:36f:551:2bd5 with SMTP id 5a478bee46e88-38a40bc18d9mr600333eec.32.1797295254773;
        Mon, 14 Dec 2026 16:40:54 -0800 (PST)
Received: from hu-scheluve-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm467090c88.4.2026.12.14.16.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:40:54 -0800 (PST)
From: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
To: maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com
Cc: netdev@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, bigeasy@linutronix.de,
        clrkwllms@kernel.org, rostedt@goodmis.org, rmk+kernel@armlinux.org.uk,
        laurent.pinchart@ideasonboard.com, chenhuacai@kernel.org,
        abhishek.chauhan@oss.qualcomm.com, hongmei.xu@oss.qualcomm.com,
        lorenzo.bianconi@oss.qualcomm.com, mohd.anwar@oss.qualcomm.com,
        Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
Subject: [PATCH RFC net-next] net: stmmac: add platform flag to run NAPI in threaded mode
Date: Mon, 14 Dec 2026 16:40:53 -0800
Message-Id: <20261215004053.3250838-1-sagar.cheluvegowda@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=b9gncdGx c=1 sm=1 tr=0 ts=6b208c98 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Xf3hWbewEMyvRAfn4y4A:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 9aYL7NSTlTjOpDQUoZUvvx0kSApv_sPb
X-Proofpoint-ORIG-GUID: 9aYL7NSTlTjOpDQUoZUvvx0kSApv_sPb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfX9GHuQAArw34z
 FLPV2zDRME7Nc9W0ZrGr5p3A/84GAWNfDatc2ATcE+025VHcR3l7Iahgt+CAHPKebNR3rsLhg33
 4brs2vmSV9NS+L9ekIFMuEwpqU0AeFp78nUXKLgUWgxGyxGg7afsCnoH5HrHlui5wS9ErP/SgDT
 g+1SVrS2NSVRrypU2GY9Onh9LtR9nThM5n06Rp+i8XewQXEOww0zF5xEeQnnqJuGFsKULt0DCeN
 YhwxPVA7IsDOfqwf/v+vWs9zzBJBK3C3g2yn1HROzTq1774D35XbvxPMn3sqFq3P32rv65BsgoF
 KN8hYEQe8WAgBUl+muxq8CTLysrGYnbEv7KuQaWMbwPBuDAyvY6fOF2RpKema4sj3nvu98ED36C
 y8fh7KFDLzogdmjdNcvMrwCSol3jgqjLt0L4C6Qxk5ufLYxM44OlOZnvCKw7IOG+eQ/TN1szAc9
 +idMMYEUwQgY4of6B/w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfX/T4jPXo9MPDr
 AGiBrStypFU7vsi6O1woFskeWaaMRCppPvfadmhGD7x2GCVJUZH4G2S/mz84M1OTvunqpToWw6A
 dSNWlzhsAjLgF+b7lcWeKF2MWMpBJRs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150001

On PREEMPT_RT the "irq/<n>-eth-0" interrupt handlers run as threads,
and softirqs raised from them are processed in that same thread when
bottom halves are re-enabled. Under a high packet rate this appears to
keep the NAPI work concentrated on the few CPUs that service the
interrupts, while the remaining CPUs stay mostly idle.

Running NAPI from per-NAPI kthreads ("napi/<dev>-<n>") makes the poll
work a normal schedulable task, so the scheduler can balance it across
CPUs.

Add STMMAC_FLAG_USE_THREADED_NAPI so platform glue can opt in to
threaded NAPI. When set, call netif_threaded_enable() in probe, after
the NAPI instances are added and before the netdev is registered. NAPI
instances re-created on queue reconfiguration inherit the setting.

This is expected to have the same effect as writing 1 to
/sys/class/net/<if>/threaded; the flag only changes the default for
platforms known to benefit.

Testing on a 10G stmmac-based platform, 6.6.142-rt74 (PREEMPT_RT, not
net-next), UDP TX with 8 parallel iperf3 streams of 1.2 Gbit/s each,
threaded set through the sysfs knob. Throughput is 9.48 Gbit/s in both
cases. The CPU figures below are averages over the run.

Without threaded NAPI, CPUs 15 and 16 spend 60% in softirq and are 13%
idle. With it, each of CPUs 12-17 spends 13-18% in softirq and is
41-47% idle. Total CPU use is about the same (~57% busy over these CPUs
in both cases): the work is redistributed, not reduced. Only TX was
measured.

Signed-off-by: Sagar Cheluvegowda <sagar.cheluvegowda@oss.qualcomm.com>
---
QUESTION: kernel flag or sysfs?

Should the threaded NAPI default for this hardware live in the kernel (a
per-platform flag in stmmac), or be left to userspace through the sysfs
knob / netlink napi "threaded" attribute, set by distros/products? If
the latter, I'll drop this change and document the setting for our
product. The patch is illustrative: there is no in-tree user yet, and the
platform glue would come with the platform enablement series.

Caveats:
 - All data is from 6.6.142-rt74, not net-next.
 - Only TX was measured. The platform enables per-channel interrupts, so
   each channel's NAPI work is tied to the CPU servicing that channel's
   interrupt; with bidirectional traffic I expect this to matter more,
   since RX NAPI work could land on a CPU that is already down to ~13%
   idle. This is an expectation, not a measurement.

Test: iperf3 -c <ip> -i1 -u -b1.2G -P8 -p6010 -t100 (UDP TX, 8 streams)

mpstat, threaded=0 (average over the run):

        CPU    %usr   %nice    %sys %iowait    %irq   %soft  %steal  %guest  %gnice   %idle
        all    1.46    0.00   31.38    0.00    0.98   24.72    0.00    0.00    0.00   41.46
         12    3.06    0.00   32.65    0.00    0.00    1.02    0.00    0.00    0.00   63.27
         13    0.94    0.00   36.79    0.00    1.89   16.98    0.00    0.00    0.00   43.40
         14    4.04    0.00   32.32    0.00    1.01    2.02    0.00    0.00    0.00   60.61
         15    0.00    0.00   25.69    0.00    1.83   59.63    0.00    0.00    0.00   12.84
         16    0.00    0.00   25.93    0.00    0.93   60.19    0.00    0.00    0.00   12.96
         17    1.05    0.00   35.79    0.00    0.00    1.05    0.00    0.00    0.00   62.11

mpstat, threaded=1 (average over the run):

        CPU    %usr   %nice    %sys %iowait    %irq   %soft  %steal  %guest  %gnice   %idle
        all    1.32    0.00   37.82    0.00    1.47   16.10    0.00    0.00    0.00   43.28
         12    2.18    0.00   34.95    0.00    0.97   15.29    0.00    0.00    0.00   46.60
         13    0.96    0.00   39.95    0.00    2.15   12.68    0.00    0.00    0.00   44.26
         14    1.66    0.00   36.58    0.00    0.71   17.81    0.00    0.00    0.00   43.23
         15    1.23    0.00   39.71    0.00    2.70   15.44    0.00    0.00    0.00   40.93
         16    0.70    0.00   38.97    0.00    1.41   17.84    0.00    0.00    0.00   41.08
         17    1.18    0.00   36.79    0.00    0.94   17.45    0.00    0.00    0.00   43.63

 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 3 +++
 include/linux/stmmac.h                            | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 889e3975fe1c..d57d84e5994e 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -8327,6 +8327,9 @@ static int __stmmac_dvr_probe(struct device *device,
 	/* Setup channels NAPI */
 	stmmac_napi_add(ndev);
 
+	if (priv->plat->flags & STMMAC_FLAG_USE_THREADED_NAPI)
+		netif_threaded_enable(ndev);
+
 	mutex_init(&priv->lock);
 	mutex_init(&priv->est_lock);
 	rwlock_init(&priv->ptp_lock);
diff --git a/include/linux/stmmac.h b/include/linux/stmmac.h
index a67f1f71eb28..5e8b839e61c7 100644
--- a/include/linux/stmmac.h
+++ b/include/linux/stmmac.h
@@ -211,6 +211,7 @@ enum dwmac_core_type {
 #define STMMAC_FLAG_HWTSTAMP_CORRECT_LATENCY	BIT(14)
 #define STMMAC_FLAG_KEEP_PREAMBLE_BEFORE_SFD	BIT(15)
 #define STMMAC_FLAG_SERDES_SUPPORTS_2500M	BIT(16)
+#define STMMAC_FLAG_USE_THREADED_NAPI		BIT(17)
 
 struct mac_device_info;
 
-- 
2.34.1

