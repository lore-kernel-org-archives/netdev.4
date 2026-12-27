Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798377576;
	b=C4oqefTqXcoY6jTysQkorZDr9Op5N6JWn3U/pfaMndwaAzPZaWPCLf6boDaZIpwahbRr
	 P8l2GEzW/egaN9SxdyQiJg1/mxe+Qq3hjRPgf7gHWEpmqGw+fjDkH3idnR5sqdKB9xgdS
	 Q+pJHMOQJQ0DOvZL5jF0d/CT7b7pJJLKKFFUBAGPqF5/Xx/ROFA+uP710hdBx7jzPp44g
	 7JikBIx+IiT/pAUYjzrNnGlespZbUPp3mPhvN2YiSlsryslIL+YBcbldfLXTSM0q10lTt
	 oB/97VWcnC2Yt4VJUycpRgUEDq5vxdT2wBX06J0GvnXrL3/qWTdnOFHP4bpp2qWXzKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798377576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=pzzKGk499GlRyOad/+NydZQrn0B2oaj7ob9Rn9ByyNc=;
	b=2Ud78Ay9VzjsDZSKrIiUP3TroEOh8UrCnpYECpjSiPyUR3CTZFmlDEUaMMMXtdoFBtuE
	 QTbFebVkFsYesSFvVN4gA4uOVJ0U8IK6uH4Vw6VkSlLwi9mzm6+IC+b+T1BVY3YwIuR1a
	 Qe8DmMG38R/jTyHFevrfRKf+VqpOFAjizI/FuUZ24kK1aACYIkdLB5EPVAJBk6T0shBXE
	 o3MiIlo6Ujm77SIFpmLWFNmgqvh/gPo8IlvS+605aR2GdkboEsbc55qZY+vl6o3m7b9Rx
	 2WNqGWs2riHoIWBCCpMsQMX3qa7GKT6DQo05UuRPbA697HoxhB8GVG3UcBpbsei4n8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=COnJ9GNQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7B6606A31A
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 13:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=COnJ9GNQ
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-68254bbabf3so411681d50.3
        for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 05:19:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798377575; cv=none;
        d=google.com; s=arc-20260327;
        b=awK7lWjskcFPqpARDi1uee73tH+FJp7CapM3VNOgFBe8XI3n8yF5uydri2WgnpnRRx
         mAnU/WZtTBdGlJhXwy5A+1w66iXQo3ETGHSKoX97grJf+FGIURzQiamw/jq/oTyOHTTg
         MJ1EW77npX33JAT1nfR8Ux7MJaT8nbne+99kobxxo1x8F1owZZx42628MTrHZak2MN1O
         VKL8YpmQZFy5FjV3KfP4g11eaSX25Qe7tfCCw3f5LkwYz7bcb2E9UIElU/jdxvGVXbuW
         bSB3QZ6QujhfqxZSVoPeRjrvZhN31D1BoDbxsf/KDTBjez/ZCmu5DqxODBNm6HdkxMZ9
         PGoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=pzzKGk499GlRyOad/+NydZQrn0B2oaj7ob9Rn9ByyNc=;
        fh=jAYb5m/PXa71aR9s1DF2jR7z+C5qOF3N5kw4g61SeLY=;
        b=MoFw7CHSPsFmcM7UEYlScLVieIF1b659c7FjQ6n9ZkGlQRpVdqcx14hWE/t30WU/TW
         KSXTfr6eCysnIkCxquvxBXQIrviByFS+VpEEtXP0God41CI79IeoaXHMe3zkoSI008Fs
         d+lOJ/Bte8X1OJW35tOzeewEmNXjxhaMF54qN9B4CRQvEDtcwQIXSE/GYgdbqQLPV/U2
         tFP8rMmfgftNQE8A7GLXbDWtHRf/CojY1Ow8hFb9SHpqZhJoWPDqNgluQI11lm6+iA7t
         D1sniDPi67UdRv8hpL2RqRlgnCNSesTWw1987ddsQSCNhyqaHVqnoMXTaNgaKtHtwHOo
         XIYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1798377575; x=1798982375; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pzzKGk499GlRyOad/+NydZQrn0B2oaj7ob9Rn9ByyNc=;
        b=COnJ9GNQTBdBXDztBLzqVJCXQJvF1EMzwCTWOt7Wx0NIKFmy0YYjTqyDRvXfGxc5aN
         8z+jshdnV2iBrse0/otulbjKAy8KzIbfOOR5LPSWWLhZbFb2FJTVE1M9IK/lBIrUFfxM
         /Rrc8JUIxvHdE/CBNfdJnhQ3/DfkbazwJxOk8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377575; x=1798982375;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pzzKGk499GlRyOad/+NydZQrn0B2oaj7ob9Rn9ByyNc=;
        b=OMUo7yaGdKlWeFKnCJVOC7A3KwqdCoQHgwVFBDl5qLkH5D2aZBX9OhcgCrt9X+gjt/
         jFdR48pV1DZKTOuVFWhCfTH+67PlvL2bmObIrKjRkeCj2VEZ3gp4IV1xcmJxxFIUcprL
         6aQUso1IRgQ4OYbLQsGfwPYY4aDQHgJRijn2TllNiNDonFjgnp/bZqeVhSttB5EYiNHq
         7xTXGddfbDzh3aulgtIP+bpDupYphYCWdBPNrzOvh9Cb3Xzv8O5g5ShJhPfQG+aa5iOS
         SHT2g5kTKNAmBtgl1f8pIMhN8XZ2/nY0hpabgfbgWKNJcITNv8LQCn1ck/w5FQRCvNDU
         sIQg==
X-Gm-Message-State: AB4q+uGx0wK+Iaq58PJGn5MiATgt5yzidoWz/gtSW1xacMdJF3AYG0NX
	J8RY5Pz6AvB8Ov7vwBnmGsCLQk/RJH5Yi03oH+y8GOvz59HPrOcUrrq0WoSQrtf6Mc8XLmBDj3a
	nEyVhnwFQIir27IKbRMGqY4qn0CeyescUc8MoBwiClQ==
X-Gm-Gg: AZFdTZeUUicAwFkJaCFpxLnTH077jbhpXBIbGqV6m6TW9sbAbLpSQ2H3i2swKoY9cRP
	LM4j+Ib4UCsclMm5p/Aj4zmc8tl1TtFluch7Rb/CKZhjj03oc79P0yjKgY+tOI54IfvBkamue28
	b9q/rd8MUhl3jDHZTrTov9ZMCSrGQZvbWOlbcjnb/qKaRs399Ygdh+64jwMZiAA0I5Cc+YaQwbE
	0daU6WjFw/ay00+j9LX65NBJ/RLMQwnU44o33pUFdwG2bj8UtJ+73NjiA1yjvN4PR5202itXneq
	LAtJl7/i3GR2cAZ1Ms/V64qj1VN3ouj82LCTgx2nJV7tw3s5TYIGE1L9fmWgsqUjYd/ynuYNaBZ
	Eo9A5tj0HvHO5vfU11UPbRJwAldkg/2U5pvAYv6YpJeUxRUmXrcsV7T7hSdbgQy7L2HksVXNxDW
	QIzlrdPqTqaGDHD8Ic53/6l4lYzlDnuD9yWmY8EMkubs7rq5mZSlqV0nnkeOeJUon2AKswSgNor
	MHSjs8R+In8frateo7iH6f1MFq9RQ0fSPPTHUTvBTmTezt9pUngj2waEA==
X-Received: by 2002:a05:690e:1207:b0:67b:fce3:45f4 with SMTP id
 956f58d0204a3-6820ebf9dccmr5713231d50.101.1798377575344; Sun, 27 Dec 2026
 05:19:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 13:19:35 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 13:19:25 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sun, 27 Dec 2026 08:18:53 -0500
In-Reply-To: <179836479473.179043.16571064963072652778@kernel.org>
References: <20261223-sched-taprio-v4-v4-1-9bd59cd70801@certik.com> <179836479473.179043.16571064963072652778@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 27 Dec 2026 13:19:34 +0000
X-Gm-Features: Aa3M54qMiwxcuzstZk_p6Y0x0VKPY51BzAqAs1FJ55UYNw45mwS-xwEBkLmOpbI
Message-ID: <CAFaZ9ep-ZSgrKa+ehbCMzHJJSxo8z0bBynYX=KBTi+PGKDO46w@mail.gmail.com>
Subject: Re: [PATCH net v4] net/sched: taprio: check the usable txtime window
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, vinicius.gomes@intel.com, jhs@mojatatu.com, 
	jiri@resnulli.us, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	vedang.patel@intel.com
Content-Type: text/plain; charset="UTF-8"

On Sun, 27 Dec 2026 09:46:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this new check in find_entry_to_transmit() (net/sched/sch_taprio.c)
> be bypassed when get_packet_txtime() switches to the pending admin
> schedule?

Yes by reading: v4 keeps a search time before the admin base, which can
make the first admin window look longer than it is. My scaled guest run
did not reproduce the acceptance. v5 clamps the search time to the admin
base on both switch paths.

> With a pending admin schedule, does this now drop packets that were
> previously delayed and sent?

Yes. With an open pending admin schedule, net sends the packet in it
and v4 drops it. v5 tries the pending schedule and sends it at the
admin base.

A packet that fits only the extended final oper cycle still drops in
v5, and the commit message now says so. I tried an extended-cycle probe
like v3's, but it gave a 45 ms packet a txtime 40 ms before a closed
admin handover, so I left it out.

> could the commit message include the
> schedule that triggers the lockup?

v5 gives a 2 ms open entry in a 1 ms cycle with a 1.2 ms packet. On net
that send had not returned when an 8 s watchdog fired; v5 returns and
counts one drop. I did not add a tc-testing case: showing the stall
needs a packet sender and a watchdog, and the taprio cases there check
tc results and dumps.

> Can the ktime_sub() in this new check in find_entry_to_transmit()
> (net/sched/sch_taprio.c) overflow s64 and reject a window that is
> open?

Yes, reproduced with your values. v5 uses the unsigned difference.

v5 is posted:
https://lore.kernel.org/r/20261227-sched-taprio-v5-v5-1-8a39f53715c0@certik.com

pw-bot: cr

Thanks,
Dickson
