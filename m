Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540773;
	b=1WTZbdmnD9JOYQPxL6IKUDeqro8+vVeDw/WWp0OGzvalMlZknuCkg62ruuCxuTRJKqGt
	 rZsdSp5OLZGlKHxa9HdSoc6Q+LCSVrdJ3MNeWilqLNcYv3rSJSFQrNAxxWM4n0VRS7kl8
	 H0Heue30VAIgaORa0pWUEZlYbHfxQi1kVco7PRbvZWNVMGnhCkfvaQFvVXFCWL/9fYaqe
	 V+3ym3orRpFQ6dnrss3TDDsN8rfuV2OZLY2awK032u9D5C7R8h8bX6xa8fGVPkqoSth0U
	 roJjLjOuoSIOX0Ra8J1Ysv+0iM6ny/MyvSTrvIrj86Wj2Cy7E6UoGbDpX73m1l325JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLcZ+y10Xa71muJhJn/odC6Z326tH0DuzqocpfU2H1E=;
	b=Ey3lWCALHD5abhRkNImMtJnXflG/Tl0/k7c79GkmnZMDoJAmYjdZ+9QCo+21XDvXKwvI
	 zNkqKJ1JIb6/ZrJFe0He8iw7Gsv0MeeI7lw//AMAGmmNA48cNKSSjGkaaOweJy/la6HPC
	 eIEWe0fO6jQrdCw5OKjFxfzOhYepcbktbMsWi79F6dqWaJ2SDGExrqqKy3GyV+ng98pak
	 HgsO+zW8Vsqr5XBXmr2Hgqy/BIJM7IK2VLnydDUdZRoAEAIqozDWQislS7aaUBbvYF64x
	 JtNBF9kgHP9c2Vx0KIZDIJZJyokEob0nw0jHzALnqXTtkoJJl79z6SPB8BIVwRtDBAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TE9Hbsnj;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BE1606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 10:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TE9Hbsnj
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8f24950ad78so2503352b3a.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 02:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798540772; x=1799145572; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLcZ+y10Xa71muJhJn/odC6Z326tH0DuzqocpfU2H1E=;
        b=TE9HbsnjangJTjlGE/B6UTx39Zx3VavW2uSTLmCY/ede5HFoSRDIGiuY+0seWxIwIW
         JnUmzRqIVCtQESU/ENmSx5eAQjc/XxlmNFK/1JdDIfPQkykDUFZXnHDEG4Ez+0nY+Kq2
         ll9R3thiVOVJsn8Pfpg0KG/IT5XR7oXjQXQdtI6aBi//uwlSbBMuOyxT/2Bm733pGV97
         V8C5rZW5j1PHCPk3nq2xG6YqqVDgmLquvIONS2PVQ2CZeiL0XxZK/z70W5uM+BopuFv8
         i7TWzEGWZmGIP908CkC8jXXj5iKzS1M4RsL5Fjiz9Ijg4zqraLtKKKcHAfWrfJ8cBt9g
         ZfFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540772; x=1799145572;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLcZ+y10Xa71muJhJn/odC6Z326tH0DuzqocpfU2H1E=;
        b=T4obKsMJ8L8ds9jwqoejt5YjOziILi38jZ99SVFd5+UOKgtmNPl35suVbl4uMTub8i
         uUIDkAEI/K8BfZDGZar4MzbuWoq7OkB9iAWDfFlMNMRNdMxMwYfn0KVYPIn7OpAYT5JP
         EqvCRRE/AUoGrOdYctzwCz1sIdvpkK4Gpq7kpGTJq3A+eG4BILVxIZZjrXSslYJ5MrDy
         VkdfM6NpqpPl9KrBynh3v/0HUPeRlIe3Y7FWEenyw//dOUt1y0liBYJVR9uF53qjnbzz
         NX0vlgI+PXXAS7K6Oet418WU766kvSCJaQbDHuSTpGg+5qj9Dsrx4pgkeROIq/kc6cWn
         heKQ==
X-Forwarded-Encrypted: i=1; AL+hErGHgX4OH7gHnf6bJO7Cu5N0bIlvTJSTS6DgBClVSrwj9F8oqtI5+63F7dWqLyFPY5qlYgttFcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBxTleggbPphboo1w1G9GcDOmmj5GxS4szhLmUA1kLbZp259Sl
	AiWV8HAqdRflTusw6/M1AWaZCjTsUXNbTld+OIc5T0zh7hDume+/9bRb
X-Gm-Gg: AZFdTZdi4Ahso9eTSJ40T4ZtndGw+P4RhhDlTLuinIkvO9oiRjJtuzNUWbb6gfF/6kS
	2OmiJoFW3jBsEy/hX30AuWqG49nQk0jWMdhQyV6nLjTRs9iAzRU/3i60PqMQuWdX51glmdlZav4
	9y4ChpXWt/iFuR2acMcd7Zo64t9a3gHu5tSgCDvm6Be60kNKpNZqtWh4/ax4WZtMxavQcUYLFr8
	gzJweb6nrGEJQIKzUCuVmE59zb5/e2flA5/reLw6xrl9TKUbcoIbVBozZl8PQuQ17gEmrAi6wm2
	qqBVrFFKVBh8+ebRBCR3LemVh8hvGFTP1SAn0FwhXQMOdgEPcrhEnHHO7QRFkYqgo+5amw9DybK
	1gk/zO3cfirlyfoHKRJax5IbX2KqJaZeFInDU/0D0WT2HX1PYUzkO4igp5EDyx90VQL4kvhxcaR
	IB8SZTXO48FF4SYdX94rvS8WqDp9vXMIaANih96OVtkjKH3WAgyRKe+7QDjFz+P9yf3fqmSPR0V
	lue4mU/HwQ9tWf6Ejgrs7igPlNnsNyhXb6afbyBuK0w1OAQRHqg7vFJllNQQpy/dkSbxD+i1rCX
	789HCpEes4qD7KauO0/KdMMeJux9nFYrfK+4f1cvhUbIrinh8FlV42Ir0X6rCJUzP/L19fDJDy4
	=
X-Received: by 2002:a05:6a00:178b:b0:8f2:3c1d:c369 with SMTP id d2e1a72fcca58-8f274dc1cccmr18999780b3a.33.1798540772436;
        Tue, 29 Dec 2026 02:39:32 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626801bsm22317376b3a.31.2026.12.29.02.39.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 02:39:32 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Tung Quang Nguyen <tung.quang.nguyen@est.tech>
Cc: Jon Maloy <jmaloy@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	tipc-discussion@lists.sourceforge.net,
	David Lee <david.lee@trailofbits.com>,
	Zong Cao <zong.carry@gmail.com>
Subject: Re: [PATCH net] tipc: prevent re-arming node timer after node deletion
Date: Tue, 29 Dec 2026 18:39:26 +0800
Message-ID: <20261229103926.488425-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <DU0P189MB2369A9B9F9FCE0FCD8C9D25FC621A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
References: <20261223021437.1864601-1-zong.carry@gmail.com> <179833825677.179043.13011457247946333149@kernel.org> <DU0P189MB2369A9B9F9FCE0FCD8C9D25FC621A@DU0P189MB2369.EURP189.PROD.OUTLOOK.COM>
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

Hi Tung,

Thanks for the review.  I have posted v2 in a new thread [1] addressing
these points:

- High: tipc_node_cleanup() now calls timer_shutdown(&peer->timer) and
  tipc_node_check_dest() uses mod_timer_pending(&n->timer, intv), so a
  running timer is never re-queued and no duplicate timer reference is
  taken.
- Low: updated the @deleted kernel-doc description and dropped Cc:
  stable for now.

The separate pre-existing UDP bearer teardown race in tipc_udp_disable()
is left outside the scope of this patch.

[1] https://lore.kernel.org/netdev/20261229103851.487726-1-zong.carry@gmail.com/

Thanks,
Zong
