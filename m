Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193704;
	b=23RH2bexyz9/g7rYnszhtwb1SQeayLXBs1uyAk+ZgF0MYD/6dObmKacrC5h84GewTs0E
	 KHMPBOb9JRdeafNqvvbIcsxVi+YSTtseo2svyixkEqekQepps8zi/il07NBtHGal8NJIl
	 xJd62lf8t3sLOYxHTYVw1QzFmspDUCzh3z5itG2l+VufDQajAT6zR4zEf0JRg32mGf3lp
	 3KBHrB75HKHxBSSU6RACSp9w9o9RGssKmEYwhOaWxG1rHLWveFnVI6IVE6A/g04bdlNI/
	 PFm9LT2ZwcpXDIWPHYpQIYHIUU30VjPho2Ijd2mcsIanxc75W3tGijx1j4qqqVvuAFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A60wBivweh6QuVE7Vc1tEiyuwpdin/c+AD79wBwB950=;
	b=VCzzMoVpo8e0FGIV4D7yPvFx1g8tESus/YEIAlpXRjptM7K9kiFeVlh5ICy4TxwC+76u
	 NVYvjHw9HTnlDRjFXFO+dDBP36xG2JwUZwcd0DEQ/QhS5HEHDCaJqrfMhiwq3hEsN0t6a
	 GTvQs0BeOUKfePNY3YyTA96d6VHzmuF2xVapYnZBWvvEFfS4MpI7HwQfMIorAbsHAEGm4
	 GQVACjdkwpBz9qHkKz8jdZYpmjMuPgkKeLhengqgrQQvKZ7X8o0YfOC3lUiqlfan7Mzf6
	 xYDyF/uzgLLedOVI/RfUJXJ9bs919QvhcLfiMzIT4zCNRjlyt/CEJiAM1vDA/htkYfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCrLuLwD;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6251D606A31A
	for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 10:15:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6251D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCrLuLwD
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa699ce1cso5824305eec.1
        for <netdev@vger.kernel.org>; Fri, 25 Dec 2026 02:15:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798193702; x=1798798502; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A60wBivweh6QuVE7Vc1tEiyuwpdin/c+AD79wBwB950=;
        b=vCrLuLwDjVa3AN36XPDmn0cRmN43HSYjx2Zs+yJxNLShPwKiMBpO1r/bzn26QQhAc3
         OZF1vW2yB4r349Kh/8fTnVLSJDMogChZDd7FJD9JlvlpTzdVoZGjOAXxpidiJrirwaR0
         5sLx8GMBK5KEixkSVBhnDb70lK76OeCIPCwDVHvnX4w332ccuxrBd1m1xYorZYdaFcAU
         Fu8VQbfy3QoA17+aQYRrjxjfPSQ6dO5qF754LeHQxq2rx3ZC1JVRWUe/gpbb3GR+gC7V
         HOHEvDVMoPO7vR/BKx5tnLxuoTIxNBAl+rcvPRN4Q3ORf85fQqCJTaiM/YK9efCcz+JE
         ofrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193702; x=1798798502;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A60wBivweh6QuVE7Vc1tEiyuwpdin/c+AD79wBwB950=;
        b=Uf9voSVwA37HAE7HY2rqwG8hLvP6bJ3I25pVmvzksz/1fjpfwHXmTnHDfFX98bru8p
         /LRkmVVY0aTwWsGJsoDyQ0woV006YBL+PSY54So/Wv8GM3olGKDOLsB0s3+nBpC9ZI6D
         wczG9I8xIt3yfiwGTrv1gEjBxWc+M7ONs4HuCa28oqzbCRTf2kPPs/hW0TAT/Jqbk7mL
         MMbHKmAeruB7IdvcjGnd8yfdv1b5ufhCtkOUbWD+aTdugFHfhrzHG2gohSo9yt6yQrVc
         NDIKBIjbXvsKSWsjPibpaCQu4NfEBxwD8+W3hSdUar4tgnw4/T5gGHypVjlqtyzq7Uxz
         OPkg==
X-Forwarded-Encrypted: i=1; AL+hErGpfDDy+sv3vedE3fDKqDTTbLnKIJTzB7eoBdlcChv1ktcWa8frHvF4La2BATNNC7qhyfBDQko=@vger.kernel.org
X-Gm-Message-State: AB4q+uELTBYySc/wnPNpUwYqPlIozmy77tDdK55Ln0t1oCoeLifkxwsj
	6CWxWi4lqkMs7K9nVuO3e1qa6W88V0SlG4q5knPyBhQsHKs28x6yLLCA
X-Gm-Gg: AZFdTZcr73gl8IlhUfwrIqBMoVayG1lCdkAfoDalJGeSmVz7xJKaZap+2su/s6ac0j5
	G+3TytD11IVyLPP/nKdT4VLQi+uLjS8pkjJqXDSSledUfsdxRWnZxr6os40M3E5GS39Lf/3DCvy
	pToCl9OdmwscYCYYHK4AAILBdh/fE8eFi18HHURL5HkxM/w2wGq/ae2ekmzuADPk3nQb9Pdh78k
	WZvH/UNUu2NyBFXQozlSCTNInxxiRZY1f6+xnHUhZXn6YS1igcIJOyGFiC0c+tDpJmj327hV3ZZ
	P4IhNrKBc5j1oJl1QW3DzLR0OBiiGbHXOqqNzK9cV2/V3S5pjBf9y0TkqtjxaWpmjfzOoqQHc9c
	8gUsAQqb3/RefqB5z74bFtwDH5JUBkx0/Oo/pzp0GcDvLmlKmr01jvsQAwh8Au2Uj19YULM2Cv+
	gVJm6k3D8Th5+w2gHNsBj1npmqOmy97hMhHfdsc262sIgaRusOIM66M3aFfykoN4o7h1ZlPpnRT
	cA8nEIOg4XlcSazK9Ja6s05/Dcan4w3XmUw7DbDXqIefM3u280ciBN4VN5YX9CprkiK9xkOoVqn
	5eammAatQOByQxOc1+cY+WC+4daKDocnLpn60ZDOU6wbzb+mkHO9gBKPl4i3cmT00Q/mS1P0pJx
	mBLx2dlc=
X-Received: by 2002:a05:7022:787:b0:1c9:38be:3d46 with SMTP id a92af1059eb24-1c9b6b6c442mr16058322c88.13.1798193702254;
        Fri, 25 Dec 2026 02:15:02 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm55592250c88.12.2026.12.25.02.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:15:01 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net 2/2] net/sched: sch_htb: reject quantum above INT_MAX
Date: Fri, 25 Dec 2026 10:14:55 +0000
Message-ID: <20261225101455.305685-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220183654.419829-3-jbt24@mails.tsinghua.edu.cn>
References: <20261220183654.419829-3-jbt24@mails.tsinghua.edu.cn>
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

On Sun, Dec 20, 2026 at 06:36:55PM +0800, Baiting Jiang wrote:
> htb_change_class() assigns the userspace __u32 hopt->quantum directly to
> the signed int cl->quantum without an upper bound check, while the
> auto-derived path (!hopt->quantum) clamps its result to [1000, 200000].
>
> Any hopt->quantum > INT_MAX therefore becomes a negative int. When
> deficit drops below zero in htb_dequeue_tree(), adding this negative
> cl->quantum decreases deficit instead of increasing it, keeping deficit
> negative and rotating the class after every packet. This inverts
> borrowed-bandwidth sharing and causes tc class dumps to report negative
> quantum values.

I reproduced this independently, same setup as my review of 1/2
(linux-next 20261211, arm64 QEMU, no KASAN, unprivileged user and net
namespace, dummy device), using your own reproducer with Q=4294967295
against two sibling classes, plus a Q=10000/10000 control.

Unpatched, class 1:2 (quantum set to Q) dumps as "quantum -1" and gets
starved relative to its evenly-configured sibling, which is the
inversion you describe:

                final-burst packets
  1:2 (Q=2^32-1)        15
  1:3 (Q=10000)        111

  control, both Q=10000:
  1:2    65
  1:3    60

With this patch, "tc class add ... quantum 4294967295" fails outright
with "Error: sch_htb: quantum exceeds INT_MAX", class 1:2 is never
created, and the control case (both classes at Q=10000) behaves the
same as on the unpatched kernel, so the fix does not change ordinary
configurations.

I have not tested a value just above INT_MAX (INT_MAX+1) specifically,
only the Q=4294967295 case from your changelog, and I have not re-tested
1/2 of this series together with this patch applied.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>
