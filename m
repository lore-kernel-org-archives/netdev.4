Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796684199;
	b=yXmcGxBR6LDCN/ezwLAraYhmcImcykGs0XPX3sGn29xJYlWaTNXM9SxIPEz/rDxCdK9e
	 1BdPRtKz5Z+X/xIP/jDQU9Zof8C1F5GbklvCiPRAt4NqwXrP3e4YGglyxzpU9WiegK7YH
	 9msP0V+/8jjfSvHsqz6kGSvdUhMghFtRY73CclBxwuV5QoRR5Yo/O2kF/lUlsLF3d8m9d
	 oTV5YziGA3tkx1S1+Xf/M9T4ufbn0zM+JT8K9f1TBUYjarjFVGaunNRb8bnosQmFcMubu
	 LUg6sZkMqv0dGRCqJN+qiCJHZdzmBwWyXPH1A841QbcUUhoaSURsCjk28uFrBLrCyXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684199;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6zN0n/8=;
	b=McTc+Quogcd6MOKQL8GqdSxKVakIX4lTfBUDMSEWrd2oHCtgvNRI3CMfF78BnlDoD2ce
	 nFA37/rpRAgyVWop8zgh7KGHnSulifc2OJ1UjbGxtglpzcsABydI7xkRWQI4kZ7kR56zL
	 Z7nfHa4H2FwOagmSAxBjQaF6DYpCygPLmv8OAnsnzoFZLe9JHvL0LiMxhTl6hcQIrIiRC
	 RpaRtbDvT9y6vT0qfYWXHxJBBXfv/VvXhBFYc8wS/vVTEz1ZpUV5xk8+qsmR4DBwPD0aJ
	 nQejbQit8qkP+CgMz32wW3/rl35EyeRk4iwLhLX6goQ5RymRlLvBqic+MGihoBZBtNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ;
	arc=fail smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E7A606A33A
	for <netdev@vger.kernel.org>; Mon,  7 Dec 2026 22:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E7A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=SjFCX9jZ
Received: from pps.filterd (m0148460.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVpY3664691
	for <netdev@vger.kernel.org>; Mon, 7 Dec 2026 14:56:37 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=MyG7dbpLYLAgXvMv9uxDhsj+6qFDHHJnijqj6
	zN0n/8=; b=SjFCX9jZ2P/i/s08BSz7J2dw3y8T4UMDmWVOqf9YHF6UHv2V/yyxe
	i8gsVadm/7IGDSEnyyWQErCUtk1+0boVUbzgO6JD5QGigc2x4QbR0Ik5URhwcL1a
	GF+T6325QczccG3JTMI8M8uCeRn+qVbNE4oPAltNyiz4M4Y9Z54nTfgQcWggLhpt
	kd2X4OjcbayDm5m+TPjlAHqQEnmA35kL6fyh5G4cI8ygannkWTphrKWDME8jq8pL
	6aduhkiWmiZhczkIOwFLPlXXN630jq64UcC6rUO1rOgwTIjmi+fYmgXuaojQo0IA
	oiUobTpsdsSw9G4wilEshWv7SQ0LBuCug==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jch0fdfy1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f400b34631so2567755ad.2
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 14:56:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684197; cv=none;
        d=google.com; s=arc-20260327;
        b=O/dNKGbNJd8YoiIDdNeuakxMMjSoNG7jPn/P0PRCOzK5jGbnS/K0ctNnZjiKXakvos
         btGmzfkGYqzDSNiHIn/3sKDcZO813eoozdH5MjY1NHoi5eKvGHXAXwA2q7L0TUbP1LjE
         Vc+JZhgxYk76nBpvKIWl2uIfCETcv5dPZm/68OdXToQShzJXV99eIAFsPVCnewtKN0Km
         n6aTcSO2/F8d57iNPn5/ER18xVdXGIGzTvXXKmrhZV52Oa1wccksV8o3c62S47u5esq3
         brD6vhdTcJQl7Xjf+rordrrcmLwij97laYlaZeFjuOoQIsdTuj/tWCg+43bcXKd0JU0f
         3XJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        fh=2L7+a7txMfRRYRG6lfF7nxtfIh2/m1ywI3u0/PGXm64=;
        b=KpTHSjpJ70UXUQsGkYz37ZUS7MQay9054E4LMIGEkbjCmlpSP9JOUbiK0QvjR086ei
         86Xp2sOOy0AL3om3q1776yxsu3WZncpG336Ej6hGe4/pCfdM0HqSSyAYTLOJdwkfOsL3
         BVfa4Nl393UzzsoBdNTVxxlifevrbflbeitf/4R6WT51118yIV6PlNbF7Tphrg56W/F5
         w/qULKJjIOhp5Q7sIeAgUbxfH+p1rWv7KHvOcjgjXiQ/y5OJypEjhs0WT8o3duBb/tBV
         4eL4tlS3rsy+Qkt+4uUTFNaNjZdvgot8ejUFkQddUjS70gKPTXcu2oxTxOPYwPLX08D6
         73dA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684197; x=1797288997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9NvajS3mzrYj5r45ZJHwQ6W6xVglbtZntqFXOjteU9U=;
        b=eBkKcBdV//D1i/o8SgjcjKJ0OYrWKUuQLzgjHq56gXe6Bx3pogxNdUIoYBF6h1OwY5
         m81tQUnO6iZKNWFxItbN692PUYtOcszFPF/d+XIUQX6kIYJB+ByXVv/pCqjYNVdcX+IX
         rk8i6CH1iPQv5CNb9SVdkmQXboVYumEut0+nnu5uKBvH+SODd1ccRK6K+N5Pk5w9Y7Ix
         kEJj0oAk5Ex6Q6hA7eNYjrEgi9NVyh2sxvTYww39vV+N5Z09IF6+57WR4s69QsH2XDHl
         GY+UY9lWRvoifWbZZbAa35e48r69l2lrEfMkIfnfb20cgY8GlllXtWt2F/OlU95ix9zl
         UOAg==
X-Forwarded-Encrypted: i=1; AL+hErFNOKXlSxFw2Qs4d7dmuxAC52BeJXKhtj1oSCwSzdQUyx2EJG2crDMijrd9nHhBgGTEXgO1iMY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlqA5H97G5RnmXNQd+9DtnY8Cpq7hX0JQkViYyZ9ssBmbCp9yP
	Co4RpkVi7ehQI4qkDxeXu8yauObD8yRJzIzx/yDct3B72D910gggcVkdBmSCCcult00ZGhiYuqf
	RckcY3/eVqrKxI27l1chcEmPref0LfOAD1F1qSDTErs7G2qnX3GQgLVv6EjCiUbYg4s8V+b82Q0
	Wspdm6SbZGJv8zCep4bWlEUD9p3WxDn7k=
X-Gm-Gg: AZFdTZdhpDr+3O3UYG5XziBmzC5eVNSSXgKKmqCyT58yS0uW0spSR8uT29nvZoHM38b
	16C6GwXvXj1bP3iIz2quRgJOvOpTTTKKMAJTfysiuGOV2SC6N6IUxsEvlaIJVRAEpxGL8cedugX
	AJ1WvvB5cV+jZnc7SuRVCqHxwTF2OGjoaFWND20AIJgiqsRcInyBYCtvwGab/jo/JW+ajAaenhf
	NMc+E13HdEqTa/svW1Af93x9Uc8A0uwwIuKDAwCBtYKeUIk9+s=
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id d9443c01a7336-2f1b9e6802fmr109070025ad.6.1796684196696;
        Mon, 07 Dec 2026 14:56:36 -0800 (PST)
X-Received: by 2002:a17:902:f641:b0:2ef:dbee:373e with SMTP id
 d9443c01a7336-2f1b9e6802fmr109069865ad.6.1796684196292; Mon, 07 Dec 2026
 14:56:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124221758.3230929-1-toddfreed@meta.com> <290defad-73c4-48e7-992f-2f34e9520bd9@kernel.org>
 <CADh2yMwjRdyiJ=EWVa8ayq7bWi2Kij0qVM607S8ur9D9a6TVZA@mail.gmail.com>
 <ec7fb901-625d-41b2-a80c-94e733d4e739@kernel.org> <5a9668b2-2405-4215-a6b3-057b4cd7f9e2@corp.free.fr>
 <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
In-Reply-To: <3f3aa6ef-60da-4320-ac05-305311fd6dd4@kernel.org>
From: Todd Bert Freed <toddfreed@meta.com>
Date: Mon, 7 Dec 2026 14:56:25 -0800
X-Gm-Features: Aa3M54qv8aplSWCNPNLZES5mfAlqe7aIWlzsMpXNJMaYc84lTQ0As3qqcAuZNzU
Message-ID: <CADh2yMzRhwenKYCZKbV3gowpBj_aoFgFnNc1Dm4QwkSPJ59zCQ@mail.gmail.com>
Subject: Re: [PATCH net-next v3 00/12] psp: introduce socket-less associations
To: Matthieu Baerts <matttbe@kernel.org>
Cc: Alexandre Cassen <acassen@corp.free.fr>, netdev@vger.kernel.org,
        "David S. Miller" <davem@davemloft.net>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>,
        Boris Pismenny <borisp@nvidia.com>, Cosmin Ratiu <cratiu@nvidia.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Dragos Tatulea <dtatulea@nvidia.com>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>,
        Leon Romanovsky <leon@kernel.org>, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-rdma@vger.kernel.org, Mark Bloch <mbloch@nvidia.com>,
        Paolo Abeni <pabeni@redhat.com>,
        Pedro Tammela <pctammela@mojatatu.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Simon Horman <horms@kernel.org>,
        Tariq Toukan <tariqt@nvidia.com>, Wei Wang <weiwan@google.com>,
        Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
        Kuniyuki Iwashima <kuniyu@google.com>, bpf@vger.kernel.org,
        =?UTF-8?B?QXNiasO4cm4gU2xvdGggVMO4bm5lc2Vu?= <ast@fiberby.net>,
        Qingfang Deng <qingfang.deng@linux.dev>,
        =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@redhat.com>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, David Ahern <dsahern@kernel.org>,
        =?UTF-8?Q?Jonas_K=C3=B6ppeler?= <j.koeppeler@tu-berlin.de>,
        Hangbin Liu <hangbin.liu@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=MtjHeGae c=1 sm=1 tr=0 ts=6b1739a5 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=JnKecZnUtZousrUlYMGU:22
 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8 a=-InJXcIRDh0R8VYYLBoA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfX36JAgz/MEOdk
 AMB9Qd/NXJKeqBwaaRB9UYtJ0GCDi3ye39rVnxPono8iX6dFqgl1TQry1D7/YlyUZFxoPdbiQfn
 22guImftmW0ExipR8F7hOHweXrm+Wy4t/43hJUc3yI7tAcVhOABRy471MyuTg5ReGh+7fk0Z4uR
 9rBB5u/rNBVxF9ptlP5fIO+wifInHFWOdeh7h0Z4EPjPyJqbXp8sHbzEYKFcQIQVRshJ/EI+SNI
 L/eHPCvL8soZFtyiPd/4p4Rmo2WfJmx3f9YZrkNjsgSm3IqawBF16jIM6P8wkyEixcNPTQaXQQk
 PiX9mbukEbsANBWEINwEpbULhEHpVf11iriBOuOsZV37iAsczZ7PbIMj+0pVungL9LO2mF1DvzP
 xDqAHVcRkZjxVrv1D9ps5oSbNQV/6a5AVSCn8u6MuwHoXXIXBVrffBrQn+zmo9c8hXpd1VtHkmN
 wf20kQmDjHPswZ+2qpg==
X-Proofpoint-GUID: p7sfOLEJUxdAnHcfGxqjgFNTw1RKtFDQ
X-Proofpoint-ORIG-GUID: p7sfOLEJUxdAnHcfGxqjgFNTw1RKtFDQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA4MSBTYWx0ZWRfXyfVz4hxD12iZ
 gHwXYevwinVrxeR6bXgtXgC5d2RQ4cteHCcIw1sCMQX0R7edccBbWT8vAC2he170/zaewxrLO8L
 TfHEKjN5BTtZFHg7YUkCvM2LIHm5Afs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01

v4 is posted:

 https://lore.kernel.org/netdev/20261207224731.1740952-1-toddfreed@meta.com

Matthieu, the tc uAPI is the same in v4, so the iproute2 series doesn't
change: the patches you re-applied on Dec 4 are still the ones to use.

Alexandre, please go ahead.

-Todd

On Fri, Dec 4, 2026 at 10:17=E2=80=AFAM Matthieu Baerts <matttbe@kernel.org=
> wrote:
>
> >
> Hi Alexandre,
>
> On 03/12/2026 20:46, Alexandre Cassen wrote:
> > I propose to prioritize Todd series over mine, so I will wait.
>
> Thank you!
>
> I just re-applied Todd's iproute2 patches.
>
> > Todd: push yours and ping me when I can send a new version of mine.
>
> And me as well, so I can update iproute2 in time.
>
> > Matthieu: Does the history on my patchset will be preserved ? (I am
> > terribly scared about Sashiko boy :)). Will I be able to just sent a v4
> > and the rest will reference it ?
>
> Sorry, I'm not sure to understand the question. The mailing list will
> still contain your patches, and the links will be preserved if that's
> what you are worried about.
>
> For Sashiko, I see that you are replying "same as on vX": don't hesitate
> to add something in the body of the commit message (e.g. it's OK to do X
> because Y) if that can be helpful to other devs/reviewers, or in the
> note section (under '---') and addressed to Sashiko.
>
> Cheers,
> Matt
