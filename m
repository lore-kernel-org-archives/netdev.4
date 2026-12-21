Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797823143;
	b=YYMBHnrl/VrVbSx1Rf1ZhYM6B1o+TLdl956RoPSDjc7r/unhnXvWOWVYvE7nKeozHhuu
	 mPMPMDmvug61G2666NAc66Z0M9V+Gs1EyLyGdriJ7lzCP6aOvzUEFCwl5XIlbh5dd3IWk
	 7R7RF9ZcPdMs0UHL33WbbCHw9f+lJV2AIBfLlWezaV/mSes6iEuM1izM//jd80vj2+Ftp
	 LcYjXqng+iMGeC2wbC7D8dgz9O/YXtfRIvZyvLJN2322EevCkZhn1egqsAmR+4ydEYuar
	 Q9D8Scx203Nz1rv73bTMaxKqMEkos0bGAH+D2o5R0GygWoWrhWzfevlDErrh9RYGL4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797823143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
	b=nSRr01JI99NE+NKIgDpCa/HT4qhrGwntGCR7YnN01CR9DAQZIwX+S4gj4zwMPjoDBDpG
	 8kG4RK6uAhEo4+jXVhqYKXkzlrgO19XClVUoHVbPWhL34/+6y/xoy/7bv5+voOesqHFh2
	 FZCjgnEsEAOJFQ+P4dgduBQhutTE6WovxXQgvL87Q1GceYgARqcgFZPKCpjWb6wFLhVnx
	 aVw1N37zyB3XBQ9XOOVtfqH2sgmLUeVlXsZBPO2nC4JnrEti/PA+bChXyIx+inv6Fmqvb
	 h/HkHbPZTGyQ+TyaM5/gHILvoghPlMPSYG6LxsloaMtO439c6BsswW46AXOFndXKhgA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1qqLWjz;
	arc=fail smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D993C606A31A
	for <netdev@vger.kernel.org>; Mon, 21 Dec 2026 03:19:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D993C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h1qqLWjz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38ab585c86aso814269eec.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 19:19:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797823142; cv=none;
        d=google.com; s=arc-20260327;
        b=DCrzdJGuJS9ogXLMMpANvsTrFs/e5zN+qYvmlpgGXqorgkeTZEh2EHyquHyI1skj1/
         PkwwDh0Abpq0zLsX0+L8j1I1AN+3pGhO7SJjm6DerD6UqSw0OvSsXYtKnSjswTuWJIUF
         XTYHSSB0NW0SKiSuwAbnTrOFQmJfDcbyNZQ+ngbNdbLEUk886eUM7/u8VkSe7UtL3muX
         Bgz92X2DCM9c1vtghLMoGIVjm6//A8B6k6glqQgTReZSYdimN/i2FAkKaWlgZgdWlC+R
         JFZdXxIhRyPTMPyFDKj2v4BPDZeG8Z4M0K/0NYyaSwaTXHKqWqHWJ+tDlh3uKAPTTI7Z
         RfPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
        fh=dIGa0z3So6+q757rcfEm0HkWrm1EwdBP+hBnIxU7S1Q=;
        b=fDx5h5intINASfG8mWz8qSN6BZMafC5FcNN3K0/FyYqW+WyCBlVmDYc4m1oLA496nl
         2EHdIzpIe+/EfgJ7MWoNXoCMBtbKXrVWdyX+r3FMRb6k9IJMtakTf0jipacv786VWCZf
         XfdTSPHFtd6obS6gmdNhCQu/Pc5nJRQHjnvxowf95Uc4If36Oaj7SDCIchd4Nkt47QU4
         Ka0AxPuc+7mw9QjdvUrB0Axe7W7dyGxJnZ5nXp1FEauIUlfn/vGA9VDn+qMOZiBWAV2y
         OQOZt0LmnCu1GBX4ZNG23JF11Y3aphQ6rKNzV5VZFXicIyRuwzBc5OHH1C61uix3Ydoi
         N7iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797823142; x=1798427942; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
        b=h1qqLWjz7kxmjEFZENNU+V80SruvBd9EfC9EYBPBZzrZJ8JgStaTx7AA6FU1nZVj+P
         T808V74WjOs6AgoklXTPGDoAMLVV8N/jJha5zwHDOywe3Re7uhagQGX7JV22ZW8eF8b0
         WiR1zzwkLf78/06jCLZ5bE3pGIm2LFFQvhj2Zkm0RzIIEV4INylIGrUvpFfa5NspZdOI
         4kF5w9WS/IUEXDxao7nHKOGz4//ULLTZptny3QjOk4WS8Pg79w9ClG3EVzoxcVysNTlO
         yUZnEFIE3X9RImQ910p+R/WkcWk8dni85ym6cVYSTYdY7ASn0TF9zwPZ+6oOKXYi+i6k
         npVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797823142; x=1798427942;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MxIE1OqCG6T1z7oZvkrRe6motKaMUm8jV4POPO7xk1w=;
        b=mDTpnqjMgICfRe2lGT6+TJbWf05zmL/swdXiIx+YLosNmv8gZOMmNaAJwJ/wvUrDcQ
         yFOB3itaclAx8pJ0Rxda6WV3TZ3nAx8RfdBxALIYF9SygnbzKYGC27Xhjg18QQKDvmJy
         IhVnbGwg2tj5YHSP/kF8YD1d1EWW+3u1xTaNd5iRf6GqrgdsoL9ABRvMmli2xbXzb8dx
         Rva232ei8ucTLdIYN4g9jlTUetDT227TDcu/KL5+pkn0G70DQ2bP++i4yISF+VhPrv4o
         WJFKSovNWaw9JvhMZpPmBiJWhZ9RUqKEWJhOUPsDVTKyfyTbITBAyVnX3JFVPYFQuLoe
         GTcA==
X-Forwarded-Encrypted: i=1; AL+hErFUswjkTviEFYyvJHtY5VWDYkoiHB1DZzqCK/OOPZ2MoEcBTU4ZADXSpeym/plTGk5UcCf6KSc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvD50ZR9UBWWUH80OUM2Zt+lkBGqvNhsz1SqnG8AfksB06+fIq
	6GOukktoCNm+w2/5NG1KhbrIdjBQ4RA+j1SF2f3Yefa3yyBrYOTEPe/ppuN6t62B8SvjiCuFutE
	FM8TRu9qc0qAXDIoipYY1nDL7Vvb8vLg=
X-Gm-Gg: AZFdTZeStHX1uR6fTAtyqMvUNhFlfNnvXx8ptPgOCIceOUTq/BPPVqHM1fc1Sa5h9C5
	/0RNzLZxESd+/g8ZgACRVF/wIhO6J22tPZCjTwrYxQjqjcOaowPV1+xAvoGTAHz8ACvcuj1Fi27
	SGCAdw1AXSAD9AnLf81lweuPm3U5pakUpRTVJttHoNnU/rcSzEaOakPMrs/dPpIbgrPgPEIbY/u
	y7gZrI2NDunW5Y/9APVPdpSs7qe2/MTcOrvxUH82nVHhatZajrDuGGoP4c4iELkW+8TPEG8zrRH
	Ah6vY7IAbz+Y0VOLjVW+rvtaxDIsEh6E2zWQ2cQjKTOTPhFvPhiQUvLGe48ijw0mAcQcR4YZNX5
	VC8+aA4cLoU3JxfsHH/tFZEE48TbRdinKBsWDL/3JQYUWYUH6nTBKoeGH3miR7ceR9D3sIdkmhc
	RmcbcFZ0ss/6NUb+XlB436uLe6pGjuLudYIoqm
X-Received: by 2002:a05:7300:114c:20b0:389:d38e:935 with SMTP id
 5a478bee46e88-38a9a3c373amr5271994eec.29.1797823141701; Sun, 20 Dec 2026
 19:19:01 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 22:19:00 -0500
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 19:18:37 -0800
From: =?UTF-8?B?5YiY5Y2a5a+S?= <p4nda0223@gmail.com>
In-Reply-To: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
References: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 22:19:00 -0500
X-Gm-Features: Aa3M54o5VsaEyJ7VoR19dttY9XvjBT02BztRYouBf-CfrmgMdltTYvvZMlncO5I
Message-ID: <CALBkoDavTasL1SBWBH4jn06SQ-J1ka6UemSmK71kODK70cOFOg@mail.gmail.com>
Subject: Re: [RFC PATCH] smack: take the socket lock in netlabel paths
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Eric Dumazet <edumazet@kernel.org>, Jann Horn <jannh@google.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Casey, Eric, Jann,

Adding Eric (at @kernel.org) and Jann here, and linking this RFC patch
to the earlier discussion on "[PATCH net] cipso: stop modifying live
ip_options_rcu":

  https://lore.kernel.org/all/0f1b2571-c573-4762-92fc-e3a8e4695f23@schaufler-ca.com/

I noticed Eric's side note there regarding Smack calling
netlbl_sock_setattr() and netlbl_sock_delattr() under
bh_lock_sock_nested() only, as well as Casey's comment inviting a
viable patch. In case it is helpful, the RFC patch above attempts to
address that bh_lock_sock_nested() vs. lock_sock() mismatch on
inet->inet_opt by hoisting smack_netlbl_delete() out of
rcu_read_lock() in smk_ipv4_check() and taking lock_sock() in both
smack_netlbl_add() and smack_netlbl_delete(), following
selinux_netlbl_socket_connect().

Sorry for the separate thread -- I wanted to make sure the two
discussions are cross-referenced. As noted in the patch, it has only
been checked with git apply --check and scripts/checkpatch.pl --strict
on commit 015013480 so far, and compile/runtime testing (KASAN +
LOCKDEP + PROVE_RCU + DEBUG_ATOMIC_SLEEP) has not been completed yet.
Details and reproducers for the resulting double kfree_rcu() race
against setsockopt(IP_OPTIONS) were sent privately to the maintainers
and security@kernel.org per Documentation/process/security-bugs.rst.

I would be very grateful for any feedback on whether this direction
looks reasonable, and am happy to run the tests and follow up with a
tested patch (or adjust as needed) whenever convenient.

Thanks,
Bohan Liu
