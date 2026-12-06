Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796516564;
	b=4lLonxlXaOpn6rYv3izroFclbvjUCQP4SqfoyDiXr8hVT9JR8aWtGCmqLrS9Xm+udcqE
	 MpRsRAvRGvAwDxz2iD6RTsRddjufcP0dHOqDX4dW57L/uBdsFSZk6CbQ4DYptnS9GwlLc
	 OQQwbEnXNjD+w5GscXPxYzYKK7vxd2j8YSok7QEWJRsvFWMdm4FYYPvGyX6af8LQ6zTJc
	 myQXTdHjX7pkexHmtJdUUpwVi/vHRsZYnUyFC1qufV1+ugq/7QNpiCAa64JutelmNv0WV
	 bCCvuzXqWu7yiIciDbiBoQO96pDWPjd6jnnKGC6ljJQNz02j+SWzpU92OD16PMWZRqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796516564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RqkRjR7UOCTXDbjZtVGEi4bPL2fv2xeLPZRxfISmRJU=;
	b=nTJxAqqZk1l7Nt6O9GUu3gpoUJeimz2FlzDqRK3bcwdZlRy8tkDhyTaKHxcNfb7ZOeAI
	 tMDN5YSl6qTJEhw7LWoVsW9tCkSRRo2aQlnv1g4M1X+Srs2FUXMG7l4yDkkUxt3G8nJid
	 oyZiHELm+UA11xyp40A8kyfhgytog4lwWLdLpAMNRb0CTu0Ub3FizusoWFX7mxPqZG9fY
	 KfExfmcVGLvAW0sjIUEhXlWin2JYrIGAQSVaZBkmHFJM7dIiur1vh2vq+UqSF+Snd9W/0
	 hgNv4ahVla+Lfu6Np8RnJsPn7Cs0j/W4F+jPnhlpILB5Hn81avaZD//aKHm5fVOfJgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8yNWKsv;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A52A606A32F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 00:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A52A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8yNWKsv
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c126f80426so2061225e87.1
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 16:22:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796516562; x=1797121362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RqkRjR7UOCTXDbjZtVGEi4bPL2fv2xeLPZRxfISmRJU=;
        b=n8yNWKsvefCSgylqGvr0v0GEhVD1MS1s44vvcMWAeKMPd29E4rVLqrAmxCgzjFQTXS
         0riW6I2s7tCtyfrUFuc2Be6kYkZyo/FCy18ySGxUs+nUS0tDIivEIsgwe4/AAR69FqUe
         cBCYzFInNq+vlDI4oS+0WHpDBi4CVTqXz5FzX92xJQKBYhCFN/DY9o/cO6aXi1JmjlHf
         NzePq+2NIGvMqAgFc6+VQSrSN+aFIS7V6wISTKwkkRGorJ3IuGuei/jOmzV7/N5C3Tpz
         oehWEgTfkMDIYV6mdKh9+vMZ5JSnpMcXyiYSJ0iHqvp79PZrkYnnuLIK1NMTg7VjIOu5
         ycLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796516562; x=1797121362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RqkRjR7UOCTXDbjZtVGEi4bPL2fv2xeLPZRxfISmRJU=;
        b=DUhBvAs0MFqarb7D+d1LDwPZbReE2+i2SLfYdKumJiBt4W7gsg/pYk0oD3xxYGATna
         dQKImhi8BKI/ZPvFQ0as6hzYc9u4BO0I5fv2HQWPHrqhup0EaTpk1TIGWzzcENWUXTN0
         MznZ/MCXkdjaTOfgLbOFqTIGdcIGiujJtHQrqhoy0IjggmT4R8exh3eLOoRRKKFjUGLL
         lvpJUUByYAdx8XkcfFPQrMiDJF3bUiEYk6P0l4swRBao0khZbguYQrWpSBM6sR2F8JpW
         cthH3g6c1sptIPxQrbm3dP6YNVI+cAe0wJNotbuP5bwMAV6kAWEYpDx/706OrVC7LZHX
         oZqg==
X-Forwarded-Encrypted: i=1; AL+hErGp6l+GzYZw0soQgNN9EQ6Ac1b4Apk59o15UMeDEAu89k1auZtLCBBgojoPVBqbPaSHKOJfY1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP7DvGRUxxG7MjjzYFzGlke8+EWgXGv+zxGT56WHaVs2sA++Gm
	HbYAptsDNVF/wE9R2BkO+JQcXPH8j23q9BO7rj8CVZhwann5Jsu0iV45
X-Gm-Gg: AZFdTZedhijCHfaUX1fcGOcp20R1XXbkQa/Cf9IB/XLDzsSfB9thZ2CaNU3C6/s3FLm
	XfSD3U0F9fmsF1v6yjoYyYbhklPjFOGcID0h8ORl0CFNl6XYiR8E8UJuXSPMah2wYM07jl40SCN
	WYx+xCzm3q12aZEcnUbzYVa+W3GkaeAPEAdqXj6jBe8jF+oM09U7RevvJKMZpcOPDn83sryogG7
	/qVcrZzyZT9LBY+BIS+C3IQmgE+0LBcgPxOkMlKwTrngPHNCCxTLtLyweqP3UO27HNZoTDH2rRv
	fnE9RNuhELiVcfbVIwywxMQSuJtsG/XfndQF3JeRJFpmtNRDh+l8Zc+MnfJ/4F5Zotzx4Q7K5fI
	wpJq2+UpdhetkU5TDMd++YJ7QuNEI4H/KahECz1de57VDAoVAUow5Bpl2igIBVVyQjGA5gFI5qN
	By3l8wgtkN642ysxpWqA4Z/xXHXGZqO3uVWFebKHDt8NKHXEgVmlQefYmAN2uwxiTODyKOHdZZ9
	BkNjvTT3J0vOKa9sPNzMisLLeR9fOIzR8XJb3aXYomnrHzeQPh7dZSLGHk85juTjSmmrBNela6p
	dIjL59q4MGdy3tp+FTNA1OVPyyWlLjRZ0mEbBiWppg/vq2iAlr4AOga4tRMuj2gU4y4LBZfJXDw
	VkC1grMzPh7wtcatx8+ESfUqPJ22HlTB9pRz5cMB8fe2H+6iusut7WO2236IlvitgO/LA0i11iB
	5NOGDE4NpKzydmR+9TMLd9tbeAukMGRKU=
X-Received: by 2002:a05:6512:619:b0:5c3:98ac:32a9 with SMTP id 2adb3069b0e04-5c398ac33bbmr76776e87.0.1796516562074;
        Sat, 05 Dec 2026 16:22:42 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8eb67sm1901898e87.60.2026.12.05.16.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 16:22:41 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	netdev@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH net v2] net: qrtr: smd: hold packets that arrive before probe has finished
Date: Sun,  6 Dec 2026 02:22:36 +0200
Message-ID: <20261206002236.1635529-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179650769062.3148.8280707500727880191@kernel.org>
References: <20261204210624.535124-1-gabin278@gmail.com> <179650769062.3148.8280707500727880191@kernel.org>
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

On Sat, 05 Dec 2026 21:54:50 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] On SMD, this patch adds a way to lose a packet permanently,
>   and that packet can be the remote's HELLO.

Agreed. In v3, probe passes the held packets on one at a time, with
interrupts enabled, and sets the driver data only when none is left.
If qrtr_endpoint_post() fails with -ENOMEM, probe calls msleep(10)
and tries the same packet again, 10 tries in all, as SMD would have
tried it again from its FIFO. Only then is it dropped, with a warning.

> - [Low] The posted/dropped counts that qcom_smd_qrtr_post_held()
>   reports are wrong.

Agreed. In v3 the drain calls qrtr_endpoint_post() directly, so every
error counts as dropped, and the warning prints the last error. The
-EINVAL to 0 conversion stays only on the callback path, where it
tells SMD to drop the packet.

> - [High] This problem wasn't introduced by this patch, but there is a
>   NULL dereference or use-after-free in the unbind window.

Yes, this is older than this patch. It is the remove() problem the
notes mention, and the fix will come as its own patch after this one.
Clearing the driver data under the lock is not enough on its own: once
probe is done, the callback reads the driver data without the lock.

pw-bot: cr
