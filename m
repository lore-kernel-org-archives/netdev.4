Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748363;
	b=zJ4ipWdyM9/fDJepSB7LHUK4z11JwgwTy5++pdVg3abW8W4Ch2ZmGIEPKYwSSW7iHerQ
	 U+C6cxXPR7YR9ONUHeDukFMde0zjWM5ud21DUfNAyW/GO0FHSLu9Y3eu6Y/b1ichmFd06
	 quAbUpUHMKrIxjHjZS4NtDhPUNN+jFKmqchWRUSosXXu3PCZGoiWKEIz2mGOq7EIMaIo1
	 9O61XEyQDUxbuO2WoQjWwlen8aDA5/Vy/tUb2H2LdXWEJ0RcTtqrHFdyUfx6BSG6f2/s2
	 MnToUTjCxgtcUdYm3OuM56qU755LwOexVOTsa5UImtZ5RG+pqENSoSGV9rMqtS9d9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=IPKhVviTRIQVSJ+/B4VlBK2X1GMQLcYwKhMd6AdMUo0=;
	b=LW+1zSWxMPYGbNbZyO93VyEQ35nHsFR3VmeCrogd7ryc/C9+O9+zAZMxvoegQcCfpTHx
	 g2kZI848T3suZX5f1Ca8wELnxPOqwTg7FF+6t15OBjGf0I53qLEohmEqjWONjo7niO1Di
	 ToX0Wa1YLbNlbvIXgUPpMmX/PeuRYSfuxqQhCJRovkczrCgtK64iQv8iA963XEHsutxSO
	 Fl1RGPrjYl4SIQbgKyPHLJXdhlevjrKW1UanR7BNHnJSehhbEaeH3EYWuoWIvyG2S3YBh
	 fIB7CQDpPLhLK/VVCvPl9JG5LvVy2ATn5QmxUeOpoQn+povn+RqEU7Itv21QgbmAAdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj06AA++;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B89D606A685
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 16:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B89D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aj06AA++
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so64359f8f.0
        for <netdev@vger.kernel.org>; Tue, 08 Dec 2026 08:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796748361; x=1797353161; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IPKhVviTRIQVSJ+/B4VlBK2X1GMQLcYwKhMd6AdMUo0=;
        b=Aj06AA++ZcNYJuEVP5WWdDXh+m3u8gpcwP5dUyCqARtcPmScAQiCmpywrqsfWd7wD0
         m7sGSfws4M4hawt4cAyGtp11O7nGL7v3jcZVjGSZ2YIcN7cnQyKpMyrvqFx9hmAq7JIq
         /193GipIf+3bP/Kb/VXK0Erzn1qwn2SjW7+FpKGbn7k4/iTRIDT90gAZz3P95GVbEgg1
         Ka+cZPQA7noPy/bS98Hiaetn2Bp3DfUxRtFI7wK8GeuMloc2wXCtF0OCrWDZojhvE5yT
         dRd5aRFDprykG14gg7TgchhtI1HbHI2stGt3Bn0YvoRJIZEy48+AQytP3/0Yqg9VUXj7
         Y1gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796748361; x=1797353161;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IPKhVviTRIQVSJ+/B4VlBK2X1GMQLcYwKhMd6AdMUo0=;
        b=xBHzDdLziiWFP/G/HKVnnAdEVl+DzAvzwYdkoUrI35OBNXsl6F1hm/2X7F0J3V4c5w
         VYkHc6hCEePPBfrugbdYh9TeAtHLoiFppf7PjLc4+WLZwheAp+dWPrOBnVHOQA2wplRy
         ROdMuKSVGPctbYlFBP45BsMTNvJWQzcFOefSUrTm0QEGT3QMO41qWNxCJjP5iSA5Sttj
         HNYLEXhXfMzXwCRMdSs/xXznWcey2c3cIAxbSwtfiorG6gqJnWu9fBTDs9bQBd3YEhdq
         zVy3SL5qBbGQr2h2aJRc7TvAWoupN0pZbP8todV34ffcYlL2Q2PxbbOwIt1DM9BHkQus
         8Tuw==
X-Forwarded-Encrypted: i=1; AL+hErHCnffAOixdEyWT1sGIpAz0f1seFR0+9Tm2V0cae0/Xku9aRn0KS44pxvu8tOSHJBJDzW9TbJw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAgLcDjSYAhC1ABGUFBg0JJ3+UA6deTZuAcGnQInpN37f75n3l
	vNSduOrMVvwTsB5C6bTdwqt4Mw/zR3TT0tXNpntmlEewHxoM7fra7QkV
X-Gm-Gg: AZFdTZeyGzbf6xJ7uLXz7zzHnf7/WhZ3YEhqWguOWrNf5aoU/xAK5b+DZFbvafpoTD/
	9wrKzciMqtcsZaJrofJMiT1o272o9EokgHG7hDZcKr6Zi91b72qUAcUOVeCrCZGJi3azaFJdMni
	VxqA/qSvS4JI9Y9unbZ66C7Bvg8N9dAPreLD4b9udKd9+7bdtkHljeUqnmFpppbVg3eTwKkNNyP
	/UYWC68u6GNWLDXLS86G3+k5XcEyXBg7s+H0kquhb3VWsXGEqoRG9fcQGPoM6GPa6/heqTDqEcJ
	+z4wGtvM9ie60MZ/UOPG6KhfUCu06o4AMWQbf4LzykVBLlOeTcijXChurhL3RzpdF//cKSpPDn1
	r+oKXTNmRiJGBWDHslcGfsH45/e99t7JqxC1HVdmqc+fKf4jqo0jB4VQYc1y2+tFciOWmT8fBZm
	+os2iae7y3cDy1PoX2LpqYxM5+jf/Xvyi2IGaeLR+jZdssGJxSpBPSG9KacKTXsWIR5QzpUN3aZ
	9J9DOiEJ/pyYIc2NU+WhitPHLNrkjVjDrurBkV86rkbqBZcxeVNSfvKxLooHS9WgenjHGEdGGZn
	oh9VwnOn2w+gH7N5EzYBTSYP/RnbdwXDD4c=
X-Received: by 2002:a05:6000:988:b0:4a7:5eea:fd1b with SMTP id ffacd0b85a97d-4d1ebca09f3mr26141226f8f.49.1796748361388;
        Tue, 08 Dec 2026 08:46:01 -0800 (PST)
Received: from smtpclient.apple ([45.128.223.51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73f2sm205106f8f.8.2026.12.08.08.45.56
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Tue, 08 Dec 2026 08:46:00 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.600.51.1.1\))
Subject: Re: [PATCH net v5 2/2] net/sched: cbs: use atomic64_t for idleslope
 and sendslope
From: Jack Wang <163wangjack@gmail.com>
In-Reply-To: <20261206133353.7315f255@pumpkin>
Date: Wed, 9 Dec 2026 00:43:46 +0800
Cc: andriy.shevchenko@linux.intel.com,
 vinicius.gomes@intel.com,
 jhs@mojatatu.com,
 xiyou.wangcong@gmail.com,
 jiri@resnulli.us,
 davem@davemloft.net,
 edumazet@google.com,
 kuba@kernel.org,
 pabeni@redhat.com,
 horms@kernel.org,
 victor@mojatatu.com,
 mhm.dawod@gmail.com,
 esalomatkina@ispras.ru,
 netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <1E6556D9-541C-46B0-9E36-E02278A01D29@gmail.com>
References: <20261205073304.86227-1-163wangjack@gmail.com>
 <20261205073304.86227-3-163wangjack@gmail.com>
 <axPz7kAf0hEBQa-v@ashevche-desk.local>
 <B815AF4F-9212-46D2-914C-E5A3392EA7AF@gmail.com>
 <20261206133353.7315f255@pumpkin>
To: david.laight.linux@gmail.com
X-Mailer: Apple Mail (2.3864.600.51.1.1)

On Sun, 6 Dec 2026 13:33:53 +0000, David Laight wrote:

> Does that actually work?

Yes, unlike READ_ONCE(), atomic64_read() and atomic64_set() prevent =
64-bit tearing.

> 32bit x86 would have to use cmpxchg to do a 64bit read in a single =
instruction.

On 32-bit x86 they use lock cmpxchg8b.

I verified this on a 32-bit SMP kernel (ARCH=3Di386) under =
qemu-system-i386 -smp 2, testing concurrent cbs_change() and TX dequeue =
in cbs_dequeue_soft():

- Before Patch 2: objdump confirms 64-bit accesses compile into two =
32-bit mov instructions. Using tc to change sendslope between 0 and -1 =
(with an injected delay) produces torn reads in cbs_dequeue_soft(): =
-4294967296 (0xffffffff00000000) and 4294967171 (0x00000000ffffff83).

- After Patch 2: no torn reads occur, and objdump shows =
atomic64_read_cx8 and atomic64_set_cx8.

Thanks
JW
