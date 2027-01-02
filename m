Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912298;
	b=mgpYFzVCne73rzqwzH1osMpppNHmWE/+kG8+n+O9Pjzon+j4vI7zFcw0H2WsjUSo0ny8
	 W97kiiFoovVKrsGbyRy02PuzP3c+2XTgtFX98hnNR5n9oW8rEV5ilhDVTj/Tj/4LonmEB
	 YN1enABX3HaismBrK8AIOzuPCsT9XkLPkhcxvaw/iJpdz0WL47JA7AN60jlz8TY14ehjT
	 j2dWaBKBENrBruSeuPAFmAv/dkU0wfU/gzwAUgNf0cmCNA5WW+Uav0F4ZeLntrYBORUzq
	 4ac+0sDRXPWgVcbL9ngvMabFcxiNbX1wTNFUPAs3T7Nb+nXH+u1c3UMWUPTBiGHfBKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8LnzOx4UvTVpBbKqmHW3J7IMhG6IH+F5GDGmsUH2lb4=;
	b=mqRvD39UNZ3WeIlJkJWYbVma3OYu6LcWyVRUP8fGpK76Wr6LMAhD3BSVhSNWjnT9Bl5e
	 Y7WJ262mUxO5oijDLiLHntQbGPJd1Oq1jyF/AvV5H07y+ceWNZDP0VACTb3sj85tKsZir
	 dpyyIj/M+o4wJ0mZwECh01e7BuPJF2N8je+0lwlLeLmM26rD1bpgjICMlJUR2A/WhDpSU
	 scuRmB/751djklPyliRhpHxy8JtVExugdredhpZ25cChDd49H8zQ4g4YtTisnWLY+WG+w
	 kn3VIaG+ypszApvpNO2v2bpWIHoAjmUGsDNjkPg5vaSU6fIj/la6amLNFJylhqeuA+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgacBPW5;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0553B606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0553B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgacBPW5
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f712c0186cso53390325ad.3
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 09:51:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798912297; x=1799517097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8LnzOx4UvTVpBbKqmHW3J7IMhG6IH+F5GDGmsUH2lb4=;
        b=QgacBPW5JKFU/LN/utZVC5zgBaKyzhyRgBmYt0SxZFQ0MX1EAeYaMcb5dx3+P6UFal
         XoVLmUz079dmm8OYrWDa3xJ2rxqkttZjOYlEo7br/ZLZeoRtWEUAdO7vjAYK7dWOTpMW
         SdVqRBLWHghjezE8AE1d8IQG4heJaMY3meyUqnFiWJ9jdYbdj9lKxhbkRVyHHZxRW/d4
         Q4o4AsGu9jtSfBrCPmsGSzEoIMRXS93vy9/x/ka/RSntA+NwJKa2ZK34tOEYYKsdV+To
         XltW7PoNAvDEN+mWHCyV5WeWEis2vvN9+H4lxXrPG+CHGtdVkgCAQp6VAgGRfwRnxf88
         l2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798912297; x=1799517097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8LnzOx4UvTVpBbKqmHW3J7IMhG6IH+F5GDGmsUH2lb4=;
        b=J5lp1jez/yXvj10QJB8jR5Go2aSEsT+DJPxI42zkkznNsXqMA/7zuj93IA5skiwCS3
         fH3ZkyAiUlo0A8P7//znUGdIKGW0rY3VONNRyOAfUccZrAjml5pYb8HXi/XKLLafiB1X
         sYYVMopHmwMtgfNVx0OY1Oss+MQPpBKwrHBHr1OEUarNltEkkWwBtAZBF62AE0rcEzwV
         Wx7qSQ5nXE8ASobEw/D50kfFySBRaLrRTD7vKY2yVRZ05UwLbrT/e1GMYW9CC4v7rtc3
         U1cGzTP566QOrIaUKYIVrW1t/4H7moIJoFXZ92Yvx7+00N9MmqNWnDZu6KtElXLeHJqw
         c9DQ==
X-Forwarded-Encrypted: i=1; AL+hErGFD80LpIW0bRDoPW5Al1FRQKNKGGT/CScYdIEzWx2uic4UWKpRHR7MWtjrl8JQMT512409Bwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBpQfwBupNqwRAnVADQxyqdc3xNatQRU2XbkOjSSATyJZ3IarZ
	kt7isOq3+LWL58Vd+kSwR1pOI9iXLwcSuaKm1KwUJcchSWdO7cv2UzlzkGJjwv9+
X-Gm-Gg: AZFdTZeEWePzZW7EWOJ3qFk0aXZ8hfqJZpsDz3K/TQGCKwtntNKiJ4jvk5bvRc0UjhZ
	gFq4OQjQVxF5ILulW7Bh1jGUNpChj80CY8j1HYFsEm5atqss5kPtz9XPBHkHa5KxzM9RErtG+Mu
	xNYeC/+04CZw4iRXWnosl9iJ2HU3f7m1UFFU26POS0TGXlS1sL+LTKXG0ANKV9eLX7fv4OJ8c9n
	CCHFEcckt0c1kuZfCX3Nlu3duy80+d463SSQ0lGdceyoP+OdSs7nCepk7NvH0geHszgfV4MT0bE
	vHH3XJTh+LqfxdYfPzxWuQ7JFnaWHbYSPsXWliI/aPAPZZB9kN74NrA1aeEpZB9wsnuUtXAdsT5
	ZhrCVCHx+ZzLa6rqD05I4dqJLE7NFQxR2MpplEikfehdR/YSZIfyLH64IiHZQhgvQyQ9RAkrPn/
	nZozqhZ+f8FDto2LiCIE0dDjDqRAih0t3zeRuIDotT5f/m3JInmiHCLLwL3cs3cHOrqWe4sjks5
	ka8fs/kNXEQo4ZuVhiTgzVDihmS0qQjnm8JPstolSNEIkSXJjf+7Gno3Twpb8OxzXnsnhruxmli
	W68HMNQHwR5XP0P9Bfhk1wCWqBSzS6bisR+7HLKcks8x8vZwjlwBBzV6esV3LTjgCGx0dNZ1Cp4
	6
X-Received: by 2002:a17:903:94b:b0:2f7:6079:d5f4 with SMTP id d9443c01a7336-2f7722ca8d0mr266874875ad.25.1798912297263;
        Sat, 02 Jan 2027 09:51:37 -0800 (PST)
Received: from blacktop.gemsbok-skate.ts.net ([2406:7400:51:ccb2:c2b6:f9ff:fe77:10a0])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f89314a995sm56979215ad.44.2027.01.02.09.51.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 09:51:36 -0800 (PST)
From: Amaan Cheval <amaan.cheval@gmail.com>
To: Kyle Zeng <kylebot@openai.com>
Cc: Amaan Cheval <amaan.cheval@gmail.com>,
	James Sawyer <jamessawyer@outlook.com>,
	netdev@vger.kernel.org,
	"D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>,
	Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	Yue Sun <samsun1006219@gmail.com>,
	XIAO WU <xiaowu.417@qq.com>,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/smc: prevent TCP from retaining freed address-family ops
Date: Sat,  2 Jan 2027 23:21:14 +0530
Message-ID: <20270102175128.685753-1-amaan.cheval@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <DU4P194MB297154611C4BC86B97AA06E7A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20260928213153.36141-1-kylebot@openai.com> <DU4P194MB297154611C4BC86B97AA06E7A72DA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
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

Hi Kyle,

I see the same results as James with the SMC part of this patch on
mainline 4282ca8931bb, in QEMU with KASAN, 2 runs per test. I also made
a small change in smc_clcsock_release(), since ad3ecb3567c8 removed
clcsock_release_lock.

In addition to the two cases James ran:

  - XIAO WU's reproducer [1] panics without the patch and passes with it.
  - After a failed listen(), a second listen(), accept() and a fallback
    connect() still pass data in both directions.

For the smc_listen() failed-listen cases only:

Tested-by: Amaan Cheval <amaan.cheval@gmail.com>

I did not test the MPTCP part, SMC over RDMA or ISM, or the races raised
in the review. If you are not planning a v2, I can send the
smc_listen() part as a separate fix, with the restore under the socket
lock as Runyu Xiao suggested.

I used an AI assistant for the testing and to draft this mail.

[1] https://lore.kernel.org/all/tencent_BD4B709F8D16281265EDBC0DC9EFC8758808@qq.com/

Thanks,
Amaan
