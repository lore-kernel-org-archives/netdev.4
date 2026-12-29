Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798560526;
	b=G/oL5qUTqWwHtHKI+j8zv6RvWzXho1KQq8+kJvb1111krqUeFS+B0M5XWGIvmhWW3Oaz
	 IteaMDjDakw1QhL0CTptn5Kpv8LEhG5pBJ6XO3hABeqxCet2ZQ+0pYYH4XL1o9dpA158/
	 M7xkPCHAZw7YY8gWSvs5Ke4xnFc16aLjJvyI9Cmbd423ZC+StK4abUuFqh3Yy6gRvprie
	 QfgyzkUolZD2XNrwNPHle3DYeH+dTkWkhF98DKoWfGEOJeKLn4hAvczng7pfe2wlN6vht
	 8so7ci1CS+Ipc8y4+vRfteDzN+HMyCTU+Ix+ryuoAATJVAExPPb+hPdiknIRkW+QcvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798560526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
	b=dikCbfFP/JDUsYtUw4OksXfyJOkoge4SBd4hpXG2qEwskEK3s5q626SWLuo4B3HIPiVK
	 4NzO438O1tBm2fE/UzWPm08Sr77CAcJqtgrziGhzT/sH7bqoSzraBCgUy9GR5j3iLQ1d6
	 lXLIWOhlO19aUcT6pzqaPyOb4fIyXUMzuhEXYbTT3NfIa8qBY9qZ06oKIul8pMrzXy24Y
	 uGZ+5wc0NAxD9vJwwty485kO54+q+JsWhYLuNt/ppKgH7ntgxNSCF5Q63+NzF9n6J9+MP
	 Fuu/GkQ3PpFyFiUBOFfT6y3MJpXgLDgKvDV+Q9Y+pEaoUmyKr1GRy6iPQFigISEKQ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wlSUDWu;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBE6606A335
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 16:08:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBE6606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0wlSUDWu
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so4167988a91.1
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 08:08:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798560525; x=1799165325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
        b=0wlSUDWuoTIsDgeRddHpS0vGL+Xym5O0zO7gKxwquTMbOUleeYIO+4XOTyQejdf+A6
         +XTktp79KeJfqNYBIw6Kjq/aEaOnsVGIjpr0humw7fNKyFBu99Gn8c1yceF7w4Vf//9h
         PhY5QrQNHjPbK2hH3tBsa15sjwVJ0ylX7JqYzIXJo7bVrWHbFWbbbcB3f63sppBPUU4P
         5h9h2qlXUqhwqK5FRRPt+8otMLIevrVdhrcNG7Zg0yzOELcVqQn/RmwF6V5LZFtY4nut
         TU3rqwjyLDmT4NVjbATxJG2c1LP2THRPbURep4uDQ8G+jZRuinefIL6DXJ0pJTOI9XJz
         biAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798560525; x=1799165325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wuy6KUdy9e8c5AYz77U+HceBkq1SQlZ8wgzsK/4EV0=;
        b=GVSnLYNSxm7SeReVCDrOd+Oo9VoyLYresrElA4jnE7Slo/lgeolrio291PYYKz+5Sa
         IWZ5UBgsqVnKYud5s0H7VEVRCpAv9wOPZwP7fa+KY/MzcJe6EZlG1etKHz5MKVkicOt9
         wWYo8EP3F9s8IXCwnbmcpEH/9VzMwEhDKZ9zrDxWI8+hztKiApAbmIFOXg7qrpMTLe+0
         bW0zQ1+bluD1XUeMBDCmE7Gf5wBH4S3x8k8+xkL+3hi+KZ66UbPNoeM4JtZ+Eez9B54U
         ord+Z+kGYIrPyLzjmemQqzDBFtejk8vQr748O1COQAMZd0SHo1FtTkFOwBv+a3I7gSdE
         HABA==
X-Forwarded-Encrypted: i=1; AL+hErESQ/L0keCF00NRc1hYZnyVx83YnMYfsBRuXo+PoLKoOaZV2p3LMLOq1M2bUt99BhT87Jay9Rw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfmkXU4FKT950TkU51ecMq2pRzh3tLBPR495cO3aJSnyVwi5op
	V8ER0LhD79wB7ANHbnRBrp9eskd1HHH6IiL6sfUpqThkMicujmKrouxR
X-Gm-Gg: AZFdTZdOSuYLUcMR4qDiBbKr+ehYqTyXTfaZg1gE+nubsmQUAzhE+xVkDLnSCSEHGv5
	YdNlTIqrc2vQ1IS19HOELSfiBqEaKsC/e19EbUJeHo1ts6bbswkDerhfpFJSwnVpsac0fQ+ifqY
	/5cVncSNEpyanODwnbDpsT39rKq+WZSk6Qi5Xup8sgUbtNE8UIh8LAu6zmv6tnW1c1cF5j8ggDU
	VWUz8O9z6RJM8UNlbsKmDIien4XLdWT7nFt5klx55gPaARgoFgy+4Qqr6DyG0dcNMACxp8YXPSf
	xxvUhZ5+tYmMBaFhmQpZPU+t8/JIxjUodqow2xz4pIBQOHPydcppqPtZFi9nXhESeictGBClonI
	/Q0W5WDFDdiq1Nh2OQmcBqj07gBo28zOIyp1PvhDOOuuuD6vJgFSbXVhTUkcRkitITuzbs2HJu5
	lIZaqC2zOYJHwI2VKBgYtMS3YaGUdKtE+zE7AyZuZfPwhsoQ3PCaR/Ujh+cBQF/+UBguGKyIze/
	EF6QDa+mJNv6kU/IV1vusUld9xsHDanA27tJrYRXtUPxFLjKQpM6LneXsVx2NN5ULS9msfwH20P
	In04StS0EWC06Tic/EfXDzoc75B8+ossGT0WGOAOytJBpcsMUt9+zEDF5PDhs3u84w==
X-Received: by 2002:a17:90b:35c8:b0:3bb:dd01:61cf with SMTP id 98e67ed59e1d1-3bbdd0162fdmr16201587a91.13.1798560524947;
        Tue, 29 Dec 2026 08:08:44 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm2288843a91.1.2026.12.29.08.08.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:08:44 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Nikolay Aleksandrov <razor@blackwall.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Ido Schimmel <idosch@nvidia.com>,
	Jay Vosburgh <jv@jvosburgh.net>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Shmulik Ladkani <shmulik.ladkani@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	bridge@lists.linux.dev,
	bpf@vger.kernel.org
Subject: Re: [PATCH net v2] net/sched: act_mirred: add an Ethernet header for Ethernet devices
Date: Wed, 30 Dec 2026 01:08:36 +0900
Message-ID: <20261229160837.1126-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
References: <6019f86c-0e05-4bb9-9e02-0c8b41e5e933@blackwall.org>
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

Hi Nikolay,

Sorry, the changelog was wrong to credit that approach to you. You only
asked for a more central fix. Adding the header in act_mirred was my idea,
and I should have waited for an answer before sending v2.

Please drop v2. I won't send more patches for this until there is agreement
on how to fix it. The bonding v2 should wait for that too, because it relies
on this patch for the receive side.

If it helps the discussion, I can share the reproducers or test an approach.

This reply was written with the help of an AI assistant (Claude).

Thanks,
Minjun
