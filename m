Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797089309;
	b=mGsDQ/2W1v0nLpaX7nRXgCaCiImcgwGrT1UJTs+ERgr6qhk9xaMnDKm3upqO/nyccPu2
	 CQWn3diGim2Rl3ntPfW056JnpSJVqNKkeOJCQrWgNeTGvE6td+5BRtYYsBQ673QERA/PL
	 0+0IfGBh6B5lzUckdUBqvFz/70BTi4z4mrj2Ln+G1IE6WZ33V2LT+hSmSWRjQvs1eKP2x
	 JxhkXx8YA1bboqZRPz84A/kvo7VIYTq9O6wno7DtlLJOk/9TsnpXoAPKMbMSAoHGvc8Lm
	 ENAzdNetE/WCTky4yXhBpEcifiHrF7/LyF2LZS6/6BwizUW3jcmHrIblMLgBoC7Oxdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
	b=0Col2eL7kGW9lsp9YkvFmqVr5yqhVECjNSscs9oOLuyszoHVLoMi/jYCtwmggYCD1TJh
	 fTOXEpUyjA5MQcU/TQOAO52uCaJanZB0yQZh/rHJL5+V9Mf8A9B9rcyADpujgB364GQul
	 8/LS68F4ocCD9N5Iaq03xajFOdcvFUyviowhp+zkU37/U7T/pOOgnWZV7wXLfoulWwY7f
	 12OQN/fk6rSlILvumn4aSdykn8b5E3iIJr5XbLNwkvAO9dwRTh6Wb98prB+NmYWGiFzy3
	 PDWUz8qh/cCKsh4wnh8hDBWjvrPXD74+/8zKmSkNDlBEPpDxzy+TrR5CygYg5Qj4AUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UEOlHzYd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hxXDdk/6";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24025606A31D
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24025606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UEOlHzYd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxXDdk/6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC58ZQf2983404
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=; b=UEOlHzYdTaLHv/ZM
	cUdH7lJA/o3FOPCZHYLpZrTbRP69gRPOR3xwXIVuZs2nGBojGjuyTNuMatWzxIlV
	3yfaDjBSr3JqUeolk+YOlwI/Dw/H59l4SkAIamGrwA9TDWcwPaKVLM2Le1s5tHB8
	TENRsSYPCHsJKpadTby9fd1AKz8KPLYbYTt79xtEWd/kQ+dCAbz3Hp6zuLqsPy6T
	/S/r5yGvGHEPy8Sz12+w2ToYyC1vK0/WM6UTVUwT8iyTEceSIO3jDWWx/KVX5e/8
	YSGLENedF4M8OgkA0ZN9n4GDh9zdO3t+dClRkqT+2foSrI7c66baZjym0GoNcuCs
	gF9K9A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh8ym2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 15:28:26 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a92c98adcso219662685a.1
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 07:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797089306; cv=none;
        d=google.com; s=arc-20260327;
        b=FLAU/FsVr3yxufq4Y95xk1gRmTGEKGQIuB6EnbHJi9l9JPM9pr9TPRzxOdnExA8ADw
         8h7jpSE/4t+xZ6UurJTM3us6sN2pNX+ZDByJNPJtjYkL8eg5bIB+azaXrl6F7EtwGvgv
         ZIjxGomPf7exldfkPe/7Xx1PAPHrVhVdTIowui3baoVf4o1PCtnRop8QoXIy6+DpMbnU
         xlDwbzEkXj7y9haS/r8NH6SvhOS+LY+9leUngv8OBth4nzmxdrTUMcftQstw5XF+1dYU
         sA2Wp5R55iolh9sW0Pb/2g2dfbhSc9dJmnAF6GSDMbUrlX/L/c7R+oq+7+2oOAaXmAG8
         wcbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
        fh=WX2zeBFXiOjrf+mpK+NoTSqNoCXN+u0z6Czvnc56me8=;
        b=iUO1CGQQgAKQhsfCHPacxPk7ThZ8ZEwP/1BAQSe01zToSbH5jr+si+OwRYEFBltgBu
         mqRZgYflIJouyGlAz+gJi15Er12gPXg52C4ZPXU3P9fGxjjuM4dFRNZxp8zBZ4UkQ8wY
         NdyDK4e2hGc1aApkT5KYl/PTCIdKVZAoa45bqUYEHlXlDqk7YY3Z+Skk1iUc6KoLZmMq
         S0Cq7U216b/dEQWlHjjHJUTLYWxJXrCDznGleRTOc+S8oMepHhjfOxXds9m7Q00NUwCn
         AfNohI2yJo3O6Gcbbsuc2CjwXqeEv4WurkKoOOY611pM+UPZUIZ7KtdpP7Z6QoiDV/4V
         O/XQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797089306; x=1797694106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
        b=hxXDdk/6vsK5c6kzKC7K/4ppUGSZzUr8CHVxS5a7xGWRxgUwsS5VmbVEaPqJ/FPJ4e
         GQg2hKSPp/aj5/plsV6nrEm7HMeiT/EmkBGPUYnyJ8grCVOCXjZB5pmDO0O0KR85aVEp
         HIRt1sWuOaONPIRGHAlPE97bPqUS+bTqvMvGQiiORW2qOhWS2wUFHm4Wtms+MSpGnT4u
         OY2tkbCdRmzmbyeXpzsGPqLuex2qxweRrpti94hddA5psrDS/BweSN/Nu51hO4Z6IRDt
         lmPmD316R4mR+UyzTKPXQKV7i5kgRxZFBgUM1IJBrl9+quTNV5A+Yg4uu1aMeY39jVfv
         wLKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089306; x=1797694106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KthjJ3UjEam+z3XLpbIUQnoa4i5mdY4NdA5fBwVMtE4=;
        b=fh4WBPcM9nuS2b35Buw9S5AIJ0dqcv+jfhJNq4aSlPa/nktofHRiRhVCnVj+LO4ujX
         MPNpZddwACt5Er1ROz6ZmY37g8r2w81b7wnf9AcPbtHYiuJ7z33RHrlx/5dNGMl7nTYg
         iuG4xKCIE3NebjvmuT4LSHutwnuISuB6t0w5erFQ0CMZxyNN13X0gdbevfs430DH3cEq
         d01wowgpzhcwbS9/eGs1LnaUoHX2/BdgQ8IEjMgPu784So6nJku2BSXGDaL6nCG5dtfK
         5gV32FnH+SWKHiTNCQlf+k/2tIxzKNrJ+9sNF57lMG21CzW/svY0PpyJsC8H/tCZUDIj
         d75g==
X-Forwarded-Encrypted: i=1; AL+hErHunvPRTZI/3hlP9BgfbyyOVRRjx7KGprrmQm59ArnsyeIcmgLN+WLr/UAQMojhndjrgV0bCsE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4v8P/LJTSkR+welTQhm4S3SVp6tkzWMKTKd5r4U8HijAraneJ
	5llUsbkoC6+Tjo/+ikh97fwO4sOv/y1q+Zcnel3q26vMT+GX6QnZ33kmNm+q1PEPAs+A+9o9zKi
	5HWjdz4ZU7oY5PGLdHhDYgUcm0+xQSdNJ+eUPGEFolUb/taepQVs3lPdjgVlzKl/GkE0if8mZtt
	TKJc0ok0d5g1nAq7ACzU51g/0FuZIVw+3+uQ==
X-Gm-Gg: AZFdTZfA/I82Pvr5Biq1pSG4RNXifsIolWw5zgFRYOWBLi/sLJn+DhemD3IwWfapP3C
	QLNMSdXnNkNxGPLyDZwwJ7Aq1QMsYsE4X0naIWngrN+ZQ+RTp1KNpIrCgAT+g3+SRyr70jPwbue
	Xe9M2TuhvHCcxZmpOwobIqgundcnVzdGH/ka87mcFaYtkUOXfVIC7nypkh/+ll2V0GPeSos0tuk
	GoOf9k6rmkdaYUbNldm2qfq3Yr0GIEr1bD5up61Dd04kW/y5hgagjtCI5nPZKgj27fAggp5HVcs
	pUCwYJOeA/aB8o5ZT+wDwuESsj0eh2AKBcgleLY=
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id af79cd13be357-94af86ad47amr427442585a.5.1797089306178;
        Sat, 12 Dec 2026 07:28:26 -0800 (PST)
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id
 af79cd13be357-94af86ad47amr427438585a.5.1797089305778; Sat, 12 Dec 2026
 07:28:25 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212101511.82121-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261212101511.82121-1-shanshanzhang711@gmail.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 16:28:14 +0100
X-Gm-Features: Aa3M54pgYz-K5_u3w0ezN-NbV9psae66a5oshfY1q_PsX3pVCkXUrcNER51eKwc
Message-ID: <CAFEp6-0joH1Sx61Yu3fuZRGXaf0NMmvFzBDbgVkicJLt2cH9VA@mail.gmail.com>
Subject: Re: [PATCH] net: wwan: iosm: Use raw spinlock for task queue
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Sergey Ryazanov <ryazanov.s.a@gmail.com>,
        Johannes Berg <johannes@sipsolutions.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        M Chetan Kumar <m.chetan.kumar@intel.com>, netdev@vger.kernel.org,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>, linux-rt-devel@lists.linux.dev,
        baijiaju1990@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfXyhJDGoad6atR
 sb/lVqGyp6OVRs/ib7wVdk2aKC+DvQS7fis5PmiH4riQSNUyTJq/KwQfLAU4qhrXr0jTvh+QHK2
 zNd4yGkIOOug5HtUdM5HLpbMCye/WIDhTAbOZm/5jE4glFBfHBZ0UuZj2XGTSWoqCaauuxyBY1B
 LsivVaE/4+34wlWjOfSAyhddY2AD9cNKVn/jQzap1fNQBp7COmfYvG59qRC46zjxv+FYVDx2mA/
 +JJbMsOwYwnGDps8hqPrWFPOg61x1Drll9H2aznYfv1dH1wA/NA2Y8I0jCQdI/G5k0M0dQTRR6m
 XoGOafE9+RUDHqbopRntM3oUI/gc4TT/k6FBVtAee7GI/BMV1K8bv94H18bDCwpFX69QrubEKod
 kgpjBQ+VidTLyBjNE/SyEuegtBqD/o2WeDVRyDlK54h8KPUheegLuwHusuH/zDvV7MF6dEFZ0x1
 AC3/kFygp5VwKDpaPIw==
X-Proofpoint-GUID: ZJ2JuY1BTkgYKqcgY2W9bPvcjFAjINqE
X-Proofpoint-ORIG-GUID: ZJ2JuY1BTkgYKqcgY2W9bPvcjFAjINqE
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d681a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=IH-Ra-Sn6dRAjHPFhk8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MSBTYWx0ZWRfX6sfX2sFjvmGZ
 E7xeHdF7xIWlzR+rwku8kPUe3l0GcKhD0uw7JcH0hovptlQvI2a5MbqHMEulPv2HhtQ/cAMOMov
 4LT2/zWpiPQeUhg5I0w+mHiFgdgD+xQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120061

Hello,

On Sat, Dec 12, 2026 at 11:15=E2=80=AFAM ShanShanZhang
<shanshanzhang711@gmail.com> wrote:
>
> Five hrtimer callbacks post work to the IOSM task queue:
>
>   ipc_imem_startup_timer_cb()
>   ipc_imem_td_update_timer_cb()
>   ipc_imem_fast_update_timer_cb()
>   ipc_imem_td_alloc_timer_cb()
>   ipc_imem_adb_timer_cb()
>
> hrtimer callbacks run in hardirq context on PREEMPT_RT.

That statement is already incorrect according to the documentation:
https://docs.kernel.org/core-api/real-time/differences.html#timers

What is the problem/issue you're trying to solve? Have you read the code?

Regards,
Loic


> They call
> ipc_task_queue_send_task() with wait=3Dfalse, which reaches
> ipc_task_queue_add_task() and takes q_lock with
> spin_lock_irqsave().  q_lock is a plain spinlock_t, which is a sleeping
> lock on PREEMPT_RT.
>
> Use a raw spinlock.  The critical section only updates the queue index
> and element and is short.  The hrtimer callers use asynchronous posts,
> so none of the reported paths waits for completion inside the timer
> callback.  Existing synchronous callers remain in sleepable contexts.
>
> Fixes: 3b575260cb86 ("net: iosm: bottom half")
> Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
> ---
>  drivers/net/wwan/iosm/iosm_ipc_task_queue.c | 6 +++---
>  drivers/net/wwan/iosm/iosm_ipc_task_queue.h | 2 +-
>  2 files changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c b/drivers/net/ww=
an/iosm/iosm_ipc_task_queue.c
> index 069075481825..70f12252160c 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> +++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.c
> @@ -92,7 +92,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>         /* tasklet send may be called from both interrupt or thread
>          * context, therefore protect queue operation by spinlock
>          */
> -       spin_lock_irqsave(&ipc_task->q_lock, flags);
> +       raw_spin_lock_irqsave(&ipc_task->q_lock, flags);
>
>         pos =3D ipc_task->q_wpos;
>         nextpos =3D (pos + 1) % IPC_THREAD_QUEUE_SIZE;
> @@ -121,7 +121,7 @@ ipc_task_queue_add_task(struct iosm_imem *ipc_imem,
>                 result =3D 0;
>         }
>
> -       spin_unlock_irqrestore(&ipc_task->q_lock, flags);
> +       raw_spin_unlock_irqrestore(&ipc_task->q_lock, flags);
>
>         if (result =3D=3D 0) {
>                 tasklet_schedule(ipc_tasklet);
> @@ -180,7 +180,7 @@ int ipc_task_init(struct ipc_task *ipc_task)
>         /* Initialize the spinlock needed to protect the message queue of=
 the
>          * ipc_task
>          */
> -       spin_lock_init(&ipc_queue->q_lock);
> +       raw_spin_lock_init(&ipc_queue->q_lock);
>
>         tasklet_init(ipc_task->ipc_tasklet, ipc_task_queue_handler,
>                      (unsigned long)ipc_queue);
> diff --git a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h b/drivers/net/ww=
an/iosm/iosm_ipc_task_queue.h
> index df6e9cd925a9..2413773575a0 100644
> --- a/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
> +++ b/drivers/net/wwan/iosm/iosm_ipc_task_queue.h
> @@ -44,7 +44,7 @@ struct ipc_task_queue_args {
>   * @q_wpos:     First free element of the input queue.
>   */
>  struct ipc_task_queue {
> -       spinlock_t q_lock; /* for atomic operation on queue */
> +       raw_spinlock_t q_lock; /* for atomic operation on queue */
>         struct ipc_task_queue_args args[IPC_THREAD_QUEUE_SIZE];
>         unsigned int q_rpos;
>         unsigned int q_wpos;
> --
> 2.43.0
>
