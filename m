Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915251;
	b=IsDoDqQZd7jH5RH0J1CnA47mJZJ/P1nCgbSCjZdkzc9bW+AUbqgIWVQ/HDS8AWEH9/bM
	 7n02PTjXea7vIJZgOSiC0wRrVyzT0Pk//NAh1ePAuVEq9A6i62W3Pbftf8V+n8g6A7XeF
	 WNxrXXSomMvZnmFzE8UlResN8KxJK9MIf9qJ8SPT391mlL9CQ+IIchjRmNO8540X4+QrW
	 n5NzjsmCER5jV5rpGwLda1/GO4g1wvkpWD7ZBU4zNJSXyVh58u4w/yLOzxaUQPYfmAHfW
	 RngmypH480ZE87GUihuRFXgxTj5JKjb+1FI3sCADgt7F++JITDhB4f2EZe8TXd835Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
	b=PrZKzZ6Lc/Uh0RrqJJpQr+uX8BzLcJoC8E4VWL6PG2BK9yptxDmdVwXhsEWgkhLyI3Tu
	 wAiqAk9T/Jjrysr2BT9mNGbBeTP7N8kq6fi8wEXENy0vKhWyOmLy57kmcmdIrh5n7bnjU
	 cF/FpXTSndIB+NtEU29q5KlKLfteW7DG9gUekb4cUymMwP3S4NDPhSKqNRYoo25xxp3ln
	 57tZwSYxeOr4bC890OCp8mw1SlnkoDepyPAYh3tcceR8YdqjQAg1QNiCYKvaxXETifhMg
	 b31dMIzftqZIAW+Y4Ggc+B3bllPOemVnu5pWwxGA2r72xXUcBRCE6wuWH4iSrYv3taA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2es2Ht;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F0A7606A31A
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 04:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F0A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ig2es2Ht
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c930481f2cso492566a12.0
        for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 20:54:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915249; cv=none;
        d=google.com; s=arc-20260327;
        b=iQimIXGm+6sJzN0zsA3x88cZcv/ltXN9yXitBM3epuit8ZD7Ig0frd83N+TwS8a3GN
         ef1URH0yAwDKNFI5YQGds+mRHcF4QO1aVGrny+/ypfwR/kN9vedf+we03LCYoTd/RF+N
         JAAt6HXFFne5Ak/cc51t+XOXVOEVEYHTwN54co4iFkRcid7rUqelJQ08GfNKHsG2pr2J
         evYsFOCkIdqjPSfAFDm/W3ZclOx94XPExrNYm2BpSsE/L6KXHLzQpDKaGzwNSgkg7hBY
         78obJN4Cr77kEtvThGwYSSMnaRLJhAu1/QRo5Gee8xgDbxNvVC7ciypnuCnpeimAkRKc
         P3iA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        fh=4RnqbtEc3wg7HoHRygi8vlVlMMirjASGUgeEELd6Jqg=;
        b=gh5TdfpGs4hFgMYFEIQs//gyqCUGfJzhtRVmsOlr2sumLI1D8E89CpgKdWQBMJBu43
         jXWLbmR/dTHTF6U/uQCafaX5eXp8zwH37+DUyj88t230ynD0Ob5YzI1FdzPeOCQF/A0S
         6OPjV3h5jUrjkya1L3RTitqJtnCRxdkRNqnrGnTe8UyUBhbN37SLjp8d+ZwhR3l1Qxr+
         soKmvM/oIvYcq7UZE3o9vCuTsYASpUi7rSF6dwOE0qp99DWXfOsRtEUFuWqn1NyndbSL
         OQt+KtK+knYDGe6qKIxQm7veFmNixXlwHHjvgBhLNqlaekGcul+ggwxelffCDnH/d+Tw
         6FxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797915249; x=1798520049; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        b=ig2es2Ht6V8ns+cnF7JFe3CvQG1PZ0Gqcyj8T0Iu5WUYcRBsD+OZs3FDn+p6dgOIHL
         3XlAmhtmOulTm7yJ+oW/z16aVGJZojIb3WKrV9jd3vD5c1E6dg9qyeQUNqougLilQ4G3
         lADugdwSOCvCqnDHbJGKxhZPCU7IZNg98YIX8sOwvGV/o3iEaK5Eajwo+byCI8EgM+rR
         3A2lq+v81sY+vnacl14r4t8gsjbh5AYD/g9XWXKxRwsPHoELb1Gd1z2l6z7uutc1QI6R
         EuvUpp+6Y9HnLzVIoh6+9Gus6tBra34QznXoXj4BPO5kZMBHE8Ip1mojTB9MoneUBhn1
         SyYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915249; x=1798520049;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkHGCINgDSY84XSZdRdJT6+Kw+hkA0hFj/JfKaJaT2E=;
        b=LXSepAWLwLP5vsm6LI6QWmpMvwMjFMo1kI7BNQQv75TUAN0hWr0tIzG+6du4CiHaTc
         4rBlEFUpEeI+vjpyJVxmh2IkDfw2tyRfaTrbLAMvAeEEVq123FU4N5eSvGjCdrkVgxDp
         qBFhdVM8In65rh7W65dJ5C1xeyIiLVQ/fzrKEXKG+3O1xiJVwjTdwoTrvg3UownvBerD
         nO1CU0/nwJpCNl0AS2cMaQwiopu2rrtuzYY9clPTOSHJWNpFPb8D4+gN3OKut90d2BU8
         Uu+POyNiDo011tufibMXp7Ba3T0izbXMHcoTn742MzPSN4Mp27Wwh/PfBhT6MNMJlmEQ
         Guww==
X-Forwarded-Encrypted: i=1; AL+hErFz7MsePvJORXJ7OI/XWglnQVV8X628syGYVK+ZtRyRMaeb2qK7WIwOFnrOR7GXjwGk8XAFubU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnFaMqKoR/YW9s4BUIroGDiI/3XxDvXbL2ajy4cIRhT3j5Y0Wu
	PSccHwz+1S61pKgjiztNkt3FEAnDiHo0eYDOzN8tVz6sne4WfvY+sNP0cxn1hrP0oOvNhhx/SiU
	6VJWOuA06rqYJpK5u+It3DNcRzlIqzsmyw3oUUjg=
X-Gm-Gg: AZFdTZe7a/4ahFdJxY3FEC/n3mADnURRwFFvsmb4JtnE1LVt+1zoTmlRBHiLiDHdQyz
	PZjiP8omzYJBBWjeuFiumyjjhMGTjNVZ7hELoocxaSgZNKlUPQ/8fspdXZ8pLibKzDVw+b6V+QT
	Yp8xP/VuVgdxqqSua1FMXKyeoiI03UFyLqT5s9+kTi8hU143BlDMUtoNYQXUccbuDt+wovYK2c4
	Zmi9nhFIETlT2wdl73jM1lSHi5Llr6enjwRkSqgWOHLAVPLPhzNkkd2lv/dH7fCTifRBFkloSy2
	kV8X1372gOg/IebujSzxGmZF1wjAuyT2Q4nBKjY89InGR5rfRKzPmNxeT/pDzoKy9r1TMga+8OY
	m3cUh0Kj4BT5+MKfOglTd8uCMaIN+o/RT43fMl/RSI6XOygr9tNMU7bewhRMMg7slvKux79BWFe
	lio4gCmaGpXjhsTC73r5urRO7tHHn2tgo21nmjpOxCNbHujxen3erwwuB1eY/qQkKpErHV/x6AR
	I7jpOONID6AU63J07kxUnAITxjuMkMjnbGdz4vb+hOCWD2X0w/ive+Y8o6vh7Vu+daLAnobltVO
	0205zQ==
X-Received: by 2002:a05:6402:5c9:b0:6bc:5f9e:cf15 with SMTP id
 4fb4d7f45d1cf-6d300085065mr460919a12.32.1797915248992; Mon, 21 Dec 2026
 20:54:08 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 21 Dec 2026 20:54:08 -0800
From: Coldboot48 <fpestudios48@gmail.com>
In-Reply-To: <20250710-qcom-smgr-v2-0-f6e198b7aa8e@protonmail.com>
References: <20250710-qcom-smgr-v2-0-f6e198b7aa8e@protonmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 20:54:08 -0800
X-Gm-Features: Aa3M54pLtzRcbzhsFROtvUAVyBUTw1bCi8hszWxOWldnsqZ5C1GUE2svB4A4v48
Message-ID: <CAKtGcbm3F0nSkYSLKWFQUGDzDp38YWZhogJWs4ZBq_-V+uCkUg@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] QRTR bus and Qualcomm Sensor Manager IIO drivers
To: Yassine Oudjana <y.oudjana@protonmail.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Yassine,

I ported the v2 QRTR bus series to v7.3-rc5 for a OnePlus 11 (SM8550) and hit
a sleeping-in-atomic bug in qcom_smd_qrtr_add_device()/del_device().  The
affected functions only exist after the series is applied; mainline still has
the old net/qrtr/smd.c without add_device/del_device.

qcom_smd_qrtr_add_device() and qcom_smd_qrtr_del_device() are called from
qrtr_endpoint_post(), which runs in the GLINK RX interrupt handler with
interrupts disabled.  Both allocate their work item with devm_kzalloc(...,
GFP_KERNEL), which can sleep in that context.  Trimmed trace from the device:

    BUG: sleeping function called from invalid context
    in_atomic(): 1, irqs_disabled(): 1, non_block: 0,
    pid: 0, name: swapper/0
    devm_kmalloc
    qcom_smd_qrtr_add_device
    qrtr_endpoint_post
    qcom_smd_qrtr_callback
    qcom_glink_native_rx
    qcom_glink_smem_intr

The modem firmware on this board restarts every ~13.6 s, so the warning fires
about twice per cycle: 79 reports in 536 s.

Switching those two allocations to GFP_ATOMIC fixes it.  After the change:
0 QRTR BUGs in 392 s.  The modem firmware crash loop (rf_nr5g_instance.c:510)
persists, so that is a separate issue; I am not claiming this fixes it.

The change (measured against v2 rebased to v7.3-rc5, so line numbers may
differ):

diff --git a/net/qrtr/smd.c b/net/qrtr/smd.c
index 40fd32f..6b11ef0 100644
--- a/net/qrtr/smd.c
+++ b/net/qrtr/smd.c
@@ -165,7 +165,7 @@ static int qcom_smd_qrtr_add_device(struct
qrtr_endpoint *parent, unsigned int n
 	struct qrtr_smd_dev *qsdev = container_of(parent, struct qrtr_smd_dev, ep);
 	struct qrtr_new_server *new_server;

-	new_server = devm_kzalloc(qsdev->dev, sizeof(*new_server), GFP_KERNEL);
+	new_server = devm_kzalloc(qsdev->dev, sizeof(*new_server), GFP_ATOMIC);
 	if (!new_server)
 		return -ENOMEM;

@@ -188,7 +188,7 @@ static int qcom_smd_qrtr_del_device(struct
qrtr_endpoint *parent, unsigned int p
 	struct qrtr_smd_dev *qsdev = container_of(parent, struct qrtr_smd_dev, ep);
 	struct qrtr_del_server *del_server;

-	del_server = devm_kzalloc(qsdev->dev, sizeof(*del_server), GFP_KERNEL);
+	del_server = devm_kzalloc(qsdev->dev, sizeof(*del_server), GFP_ATOMIC);
 	if (!del_server)
 		return -ENOMEM;

Is a v3 still planned?  If so, would you like to fold this in, or should I
resend it as a formal patch on top of the series?  I can test a v3 on this
device if you post one.

Separately, the same port also needs a NULL check for ep->add_device and
ep->del_device in qrtr_endpoint_post(): only the SMD endpoint assigns them
(MHI and TUN leave them NULL), and with oops=panic on the cmdline this board
did not boot until the checks were added.  That is a separate, also measured
issue; I can send the small diff separately.

Thanks,
Coldboot48
