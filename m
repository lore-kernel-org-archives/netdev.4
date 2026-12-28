Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798479848;
	b=TH3WQkVDh9FNS5d3cy7S108oUnynsei302xqMIfw8X7G/BZ2qL7DJvqr68k+nrnmUiGh
	 hB8s0sut2tK0hppzV1DT55kpp/22Z/FzgMKXLHilVDWFzLzVpz3pha6v+fpjyzgnUpgzt
	 /LvnZvSdWGbl0u/BG8WSpL2WWhbD9alHWLriY/dbP7WpgXsSuNfm50hH5sT9IkSvsTCiN
	 Izm5ulc6jjf7nZrUS4o3rXYxlDgE3oA+RCq/Wq+/kJWcsuOzOiewz34RiwiBYhCoexdLj
	 LfIdwCfSWFPN9ZKYjxWPdQWzOh4LgD+7uFvuS+QlcKzj4DncRftO67kIKTMy5DXdwjQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=41X/ALxOWAqQlqaH+XGM+pIqwIM0BpPx7p6SGmo+Mps=;
	b=lC6MnCxLZDadD6QT8DjSxmGfbXPsuCW8ve63YGZWurwC9mvMDkB0Wh9S2eTUSdqQF0A2
	 h+1lZNVDtlfQdH5mlK2apTGd+SiBH+2y4KYseNClXLywXP7MlIATZYQVofCB4yCdDWEHB
	 QGD9guh74uDBYgbtt7BV91SNG8D3L12hyRRuK2acGjgOePf5LgH4UbXnfwILHrrjLI/Vr
	 jDUUh35wPzXUGjx/rRBqnmej2YXvCXMM/2lcrwLBoLVygRsgFmDdqG5s+Q3PRw/Ba0M+j
	 sWx/X6jwUqF4GcSOCKwQg+KhZBSEjytZ5n1DfNdEG15PM1ktbDf1kCJJbAYOSgup/qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fj/KyavT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63184606A335
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 17:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63184606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fj/KyavT
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-68253406153so1217691d50.2
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 09:44:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798479847; cv=none;
        d=google.com; s=arc-20260327;
        b=H3l9e0QVXk73vg8E2nO+QYhYg3BP2+Zu9gzvTuF42nERZzCXUNOQARCtqXBfVMYuQT
         3DYaVUUAODc1BEv2m2y0MACRGK9FzyON8EDhdny+uv1YkbqYuDuKje6lltYsAyzXGVjJ
         U9FpsVkIci0y4nVM0SDQ85ed8ud2rcHmhHSaQOIVNq5sCi83kJwkQvrElJk8hhDbf5R1
         WdUiz0/UEIOGUQEdQYqzM80459L3jhAxHC1MNh66Qa8Or4zi4bJI6E6Ezwvj5P5pTaNG
         4xA0LKi0QDE7GSAMYba1L0nHVxQwps0Ztal1kgCX/9Cs9g1IanUIiSCru+D8I4gcEEoD
         jh3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=41X/ALxOWAqQlqaH+XGM+pIqwIM0BpPx7p6SGmo+Mps=;
        fh=egFk1L8/gpsofeOiry4K3SmSd3YETI+zkp4nZk6uCHs=;
        b=lozAi9nyGJqW1iOtAjYW9aIQ0W7EX5LThrKcxYS0c4f/dRjoSKVcEeBVuCx+RQqz+p
         pk8QbRslN9qq92r1tI2SkC/6k8iJILXfgXNFcdY91MEb8je8S5Q5vm3UDFH8IXJXEm/+
         h8Nhl9vZSrP8t4G6d5FaN7r7QogVTERs98YtaYYqbPNyyZxUb8X+0hKBkCfbnLd0wAbG
         iV3s6w5lmlXOSHrvDlzsmchGB6HeKpU+0yyZtsw4NRMIGEF2j4+i6cTcqh4Tavp0As3f
         3glulGvQFcgTEQlaGuwMOREifQ6ZKMgvDG1sOV3M9ffWN9njHhgTkcElsrYsfovl8zRB
         06Ng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479847; x=1799084647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=41X/ALxOWAqQlqaH+XGM+pIqwIM0BpPx7p6SGmo+Mps=;
        b=Fj/KyavT2tt5pi59pBFbploPRHU0lQXrjVP0jzSLFBzEyKbugSbALrzydoj0jim+Kg
         TqYwUnT1RWiEoW300hIaRuvXqrEiMgnHxylbdk6LwLcKKyg2gjOMlQIuGkxMebzFp2vL
         rj7uyEAOhDFPXTHMWXC6ozcCpHF2T7lYqpzolf2JkCjqHiIu7s1/B2A1iNi0wMrHJEpE
         1JHdc1oMCEBb3ipgQX1mMZ0trxGkjJO7Vza6aYy2PqeSJ15ie6gmldu9KRVESYbfbDta
         cck3ks8GVN/key/0Pj0JJ3MXOS+UIKksugmdQHOARL8QJVU39jisUPc0zjBwpFgSqu/A
         HlyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479847; x=1799084647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=41X/ALxOWAqQlqaH+XGM+pIqwIM0BpPx7p6SGmo+Mps=;
        b=k83FMmFGxppKHwGnP8nsnhnXtOdPLC/s5mPFnYhGWaKztIyge4SZPyq+NhUGiFyemP
         H5NCCH5EhKgoh7GRzcdtVRH0N9ldyKg2bajdmbPlOpMB1bC8ecrzJBEHqvGwn0jXYeP3
         bkhvG67uTBrL+l7nDW6W6z9BIyzwxk+HEfGhnNlaKKIG1rFJDfFO96CdNc0yjgxIGhv/
         CUBZECZZMLxGocCoYKVgHpSKtEgFcvinPRvZ+i5TQ6G1DmnDURXu4c+72lq2btgvRudl
         QAx4I9V0vjcdpFDC8XMkUPTB45OR/ifmx7W5Dpt2d1vSKoabHA5JQfn8CIXSCKkkCYMb
         pSfQ==
X-Forwarded-Encrypted: i=1; AL+hErH7mLPd59aZvdxUJVpYOTqat+e2+7X4EKT1EiCP1Wa+1RWL3NSSM/KyRbP357+JGtOnpo0hdp8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEomcYc19ZLuQiOVmFlaqxE0UmPegHQHT21npqR6ZJI5qb8URrg
	MOJezH6Bg1/IRkC9/gvxvQrzJFeYtBSpzhC0HlxHc5gIXHO0Itehd4RNzeicgnY+8+T+e2dOD+b
	ZIWtRbg0q9n/+HW0OIR3r776E59afrk0=
X-Gm-Gg: AZFdTZcapylhM/Yakapfo0i8v5gj21dtfzg78dSVtb7j1AeRvb5UILI/JD+zYRJI/p4
	GT17MP5yeTJKh0clZ3FOsxnGnGE+3Fg8dHS1+yBnGfNbdg2lpz79kDCCWcYvfupmwlarFtig8p0
	CTjFyFYXG+AMmgDPT3LPg1IzIvUbzwycMHZHeTOoGF+/124hzQD3cwqi5l26zsaWROwN1FLPy7U
	KxNNVXmLY1mXY/0/Xg2hKybpf94FA4KMbfRM3OtdeujpIeStXvJgLcyvL+3OHp+4yNWV6ebTgVS
	J0zHL5PckF1toHMuZ+WbvJ4JG3OPt3mJgEgfzoq4yZwjI/VYSvHewgVKwu0Pn1OUWwznlvyNP87
	Sh6WENIIGr8TzF01xqKaqRpxY1l57+HgSJjm6d5En21ErUWk/QsbQqB/QU9DDiL2bNEwZRihtHy
	V6cOIV3MoPahOOvirJ
X-Received: by 2002:a05:690e:1186:b0:681:ed43:7ed3 with SMTP id
 956f58d0204a3-6820eb88fe3mr7337256d50.70.1798479847189; Mon, 28 Dec 2026
 09:44:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227034553.633508-1-koralilgun@gmail.com> <5ad1b42a-072e-4ca0-9df5-2d1ee724b1d0@blackwall.org>
In-Reply-To: <5ad1b42a-072e-4ca0-9df5-2d1ee724b1d0@blackwall.org>
From: koral ilgun <koralilgun@gmail.com>
Date: Tue, 29 Dec 2026 06:43:55 +1300
X-Gm-Features: Aa3M54oEMpk9k7OEqYJFFPlmcyxCeA8xg7l-cu1vHYJBtnBNykz1VxMhu8o8AK0
Message-ID: <CAJaexphxWQkEb0T=VF7Edcdf2F6mm35sdSAQ7fy8TF3ypdpmGg@mail.gmail.com>
Subject: Re: [PATCH net v2 0/8] net: mscc: ocelot: fix the offload of a
 bridged LAG
To: Nikolay Aleksandrov <razor@blackwall.org>
Cc: Vladimir Oltean <vladimir.oltean@nxp.com>, UNGLinuxDriver@microchip.com, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Ioana Ciornei <ioana.ciornei@nxp.com>, 
	Ido Schimmel <idosch@nvidia.com>, netdev@vger.kernel.org, 
	Koral Ilgun <koral.ilgun@adtran.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 3:36=E2=80=AFAM Nikolay Aleksandrov <razor@blackwal=
l.org> wrote:

> This really bothers me, how can you send *8* fixes for a hw switch withou=
t reproducing
> or even testing any of them? I wouldn't do it unless they are really very=
 obvious and can
> prove without a doubt they fix anything.
>
> I am not ocelot/dsa maintainer, but IMO these need a real hw verification=
 before getting merged.

Hi Nikolay,

You are right, I did not reproduce them. I found them by reading the code,
and I have no ocelot board to test them on.

I do not want them merged untested either, so I am marking the series
as changes requested. Perhaps Vladimir or anyone with a VSC7514 board
could run the series, or suggest someone who can. If nobody can test it, I
will withdraw it.

Thank you.

pw-bot: changes-requested
