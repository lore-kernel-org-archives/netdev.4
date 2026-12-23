Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798062434;
	b=jp0R76FrpYVAgzubm0NZLRZ4alXaumZQohwBv+fO4kcDFyg2yAm5LjRxc38Ipot5/KQQ
	 +35PvfRWrjG+EiFTDMHVRwUGES1PcAjQ6ug4cMBn9exnacr9Xp4IrsqklndJm/549rYut
	 NIHWzsdSFWMJg3rm1v1w43lmBok8f1Stbu3m1iwinRnBpkG7luQAop/7/eW8BddY9lrxs
	 4jnowgsPscFrKENnpezMUSbfaC2eG8ZzriwM0mUtZXI2SHNIsK9n+jkBCe/RNj6WTkqIZ
	 TAitA3VsKRXWdl1zxsz+YIK+AistOjyDIdMkibwGYbngJuAE1GUBgvytvMtRWk9fffg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798062434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jvX9kQnDq9Jg99eNxEoKZQCzeRGmwDfaut9aH7sIvCM=;
	b=ikTAQdv0n0Gz+T/pQ8Y1XqpXz/S/rzh93AZw2MVyBU5yS8Kp6i9NM9I86ByayVx8OCSL
	 AOIT/7yl6PE1yfj8h5T+zObKELWVAgBk+fcVg17rzu4SZA+cYnwvE0/pS6CqlUkiuJ9Rz
	 x850KPympTAuwYEKS9LNHyfJdxNs+XErjIR5MRlOMZQW2xSYkDybKb6LsjYX5RYVuqDzW
	 MkRvxqrXJHzbi9II+hKKB/SwvDPGNRMjek9WXDh4GExX2JciXq63axE3xeFYzvNoT0y4n
	 5Z2G8mxuVjg5H/CqDWqLCG6zssSZ8UT1GuI5ze4AuLeF9UF3s8cDuBV/ojZ8rO+GB5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pK/Bq5dM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 223A7606A31A
	for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 21:47:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 223A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pK/Bq5dM
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8a2518f7cso2299912a12.2
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 13:47:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798062432; cv=none;
        d=google.com; s=arc-20260327;
        b=irR51OJW7BJeMeOxdEr9uGmQ/9dAVtJ+zoGeTIPo2nM52j7ywZDg+NmThHG/krZZXb
         wLmiDX567gmNnqWyqOSRbAq0xX24tLRsJGTR3aZhFETzdaFRTaOUoka5boHgc0QxspCq
         W1ymJhxuU0tYCl4ts61/uuNe5KhGgQCXQi6aNOgKqCUci4DcAQTCG6Ulxka78ixD0xGf
         Ut11y7qKUE9X5VLljbdmKu5ktG71dRG7CIrDtA9FIY5gCk4cXb/mhzeZQ8+HDJ5ebuth
         e0lGSxI+c0w/Hh8aEL4qVhdze/LoHPXQURLcQ1WQsF1SvQkYomdWmD8mBw07e/CSvQdv
         BzOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jvX9kQnDq9Jg99eNxEoKZQCzeRGmwDfaut9aH7sIvCM=;
        fh=Hes85NPIWUNeto4K7433QDRCBH+tqlx6CRVhyXP2Kok=;
        b=nlzLU5NwqBZh6j1H2kJIkZPH5/pM2xGrUnz7QggxHyj+6P1fX+UZzbs4eI67DlqCMJ
         P/qrpZgomflaDaqG2Yxiq287lxc9pMkmcfqvZ3k+YcN7pt68cQI0UTyJjeH593NPQOJO
         WF13cERrZv3Sjg9liPsqcOx3eeIm2vC4dHPY9tKLMBtfgOah/0abng43UsL/P4MZL/e6
         eHU6ExwnzZLJDeAdoKo2ReXWHdGCADVbXmn8P1afxF4KzzDGijpA0E6uT9vAsoqnAr5j
         FdtrUwXKP64mHqNhh7LDqs9V6Yhb62I4Z5Jz1yWp8sKaZzrKyYJ+abBPHSzIJY5Ztu/c
         Recw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798062432; x=1798667232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jvX9kQnDq9Jg99eNxEoKZQCzeRGmwDfaut9aH7sIvCM=;
        b=pK/Bq5dMvttXpSgaNL4p/5Iu9DcnbThb06QRLhjLQwQUfTeRBD3Qn6nuDjySUb48XW
         liOlczRms3nreboYbfo0Yt1yLfRwI9mtYO+o/bJOD6jaeE22ot9D7C84U1k2/pFXD6Xt
         MaRkMr+D9tMwUSingWES3pVDbdShLcIBFhNIyFc7QxBosTMXxZNhREbjSoBwX5YbBkJp
         eB1wIQTkmylpy5C2HYsf8wS3FP6SOc73wqRYQ/Vl1B9XLLSilN7+S9ZXDrARXg9CD1+d
         aylhT1YfJ1K2hQJXUiMALoBMJGC/pZf/PkafM1x+WOEwTLBDQlzbtjC3mVum68xczkHI
         QJ2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798062432; x=1798667232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvX9kQnDq9Jg99eNxEoKZQCzeRGmwDfaut9aH7sIvCM=;
        b=likiDKyxRT5xyg4JUIAcUUvr26yX9olN9MtwA/CkaaoUF8FFeCVT8+umbWUjuTi6m7
         GoqP69NoV26Mfv8kxS3CEDURJ9axZcouKQBUfi8qUeEz01toeJlka9BJMobptSPQJkax
         eILRpUgCIYmaMyTtkYtWO5R1jXeF4xx7C/j3lonjB3cruc5LNCCTgPHvyIwiSA1tK7v7
         TnZAPldk5kfzifMBHw2t0FbjGBawZVG5A73HH3mxHSYwfeM9mxyVpmgwsbULcMvcChxD
         N4FN0Q88tOsgReBDNeA/0CKRC7poU90aKeShbfGEN4LSZSUw5xSWZ5zeyKQIUVzbyKqR
         cGiQ==
X-Forwarded-Encrypted: i=1; AL+hErE5Im2zSvUthbnYecaZC49SXTpD8r02lSSDW5lCjfKMWM0myb6fi4vB1tjMCVLsLMyyZNFwDdU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1LVjDx5rF19EhWcXEEgPKiM/EuHveY0Y3WAxsikiq+DYRtlTz
	fgQTTbcfHr8balJCCy/Ux34zqcLKIrA6s5XEXYrn+IAo0zywazOsUsEOcEY2K7T2364pLpyfRRe
	0HyFY5CU6aDup38/aQQfVlhCiw/xsd/I=
X-Gm-Gg: AZFdTZcv2cbK0ieyy0JoiOlUKJAFkiwEBvI84fMsOSHmdGE5pwHaaEx1ra3mJCUK1kl
	0wr7K/PvoaeM0wxt1c1rEtX/L9jaOHyAoafyvy6swcXwPscEhLzAmLFfhpRsJgYcH6E97d0hMOQ
	WeFzkK3hYMXsxotP9uUnaaj0krm9cmiyr/gbcnORs6fXYTLvDQzXiO0721vQN28RHkr6Nmtv3Gg
	/fRUcKn5UzdaQ62W9x7edgx1jlEPNnPV0G8sAptDi+FJoFQzVzB7w1xd8al+iscz4K28RdtR2Rw
	MhPt7oixUakNaSAKdjVMubvPHBle083nPl6C6xROHl4L0cCY7p4B5JkOsp635b5dWXEDZB0u1bs
	isU6TgNJxmb83iNHvfhcDXJaTuCTlONqzlaKAxaiVJSCykxGF+cOJKnmJd6zJa6B1PiJzKA==
X-Received: by 2002:a05:6402:1e96:b0:6d6:38e:ba6a with SMTP id
 4fb4d7f45d1cf-6d6038ebe37mr123182a12.10.1798062432265; Wed, 23 Dec 2026
 13:47:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219162112.25733-1-juanagusnicco@gmail.com> <179802882815.179043.10484280577660925498@kernel.org>
In-Reply-To: <179802882815.179043.10484280577660925498@kernel.org>
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Date: Wed, 23 Dec 2026 16:47:01 -0500
X-Gm-Features: Aa3M54qdg1W29TnrxFC3WRivUI7DddAKmJSSOCyYTT2Cc4weNuRDLcU0xZVYSy0
Message-ID: <CACQ4AciNsrj39T+7jaS=nnDa+KbqWXWre7Y2YhAXJuTZpR48tg@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix nasty UAF when listen() fails on a
 previously connected socket
To: netdev-bot+sashiko@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, ncardwell@google.com, kuniyu@google.com, 
	willemb@google.com, horms@kernel.org, dtatulea@nvidia.com, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<netdev-bot+sashiko@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The stable annotation and commit message leave out a
>   prerequisite that the fix depends on.
>
> --
>
> tcp: fix nasty UAF when listen() fails on a previously connected socket
>
> This patch adds a check to inet_csk_listen_start(). If unhashed_state
> shows the socket was previously in ehash as a non-listener, listen() now
> fails before TCP_LISTEN is set. This closes the window where tcp_v4_rcv()
> and tcp_v6_rcv() could treat a formerly connected socket as a listener.
> The patch also records unhashed_state in __inet_hash_connect() when the
> bind2 bucket allocation fails.
>
> > The check relies on unhashed_state, which inet_unhash() records when a
> > socket leaves ehash. __inet_hash_connect() also takes a socket out of
> > ehash, when it cannot allocate a bind2 bucket, without recording it, so
> > record it there too.
> >
> > Fixes: e994b2f0fb92 ("tcp: do not lock listener to process SYN packets"=
)
> > Cc: <stable@vger.kernel.org> # 8cc3aef0cb19: tcp: Do not allow buggy tr=
ansitions between ehash and lhash2.
>
> [Severity: Medium]
> Should the stable prerequisite list also include commit 404381b4f105
> ("tcp: Set unhashed_state in inet_twsk_hashdance_schedule().")?
>
> In this tree, the new check depends on a third place that writes
> unhashed_state:
>
> net/ipv4/inet_timewait_sock.c:inet_twsk_hashdance_schedule() {
>     ...
>         icsk->unhashed_state =3D sk->sk_state;
>     ...
> }
>
> That line was added by 404381b4f105. That commit has Fixes: 8cc3aef0cb19
> but no Cc: stable tag, and it is not part of 8cc3aef0cb19.
>
> Without that line, inet_twsk_hashdance_schedule() takes the socket out of
> ehash when it goes through tcp_time_wait(). The later call chain
> tcp_done()->tcp_set_state(TCP_CLOSE)->inet_unhash() then returns early,
> before unhashed_state is recorded:
>
> net/ipv4/inet_hashtables.c:inet_unhash() {
>     ...
>         if (sk_unhashed(sk))
>                 return;
>
>         sock_rps_delete_flow(sk);
>
>         inet_csk(sk)->unhashed_state =3D sk->sk_state;
>     ...
> }
>
> Take a stable tree that has only 8cc3aef0cb19 plus this patch. A socket
> the user still holds after FIN_WAIT2/TIME_WAIT keeps unhashed_state =3D=
=3D 0.
> One way to get there is shutdown(SHUT_WR) followed by the peer's FIN.
>
> Would listen() then pass the new check in inet_csk_listen_start()? It
> would set TCP_LISTEN before get_port() and hash() run, which reopens the
> lockless TCP_LISTEN window in tcp_v4_rcv() and tcp_v6_rcv().
>
> With SOCK_BINDPORT_LOCK and no SO_REUSEADDR, get_port() can still fail
> with EADDRINUSE, because the timewait socket owns the port. A later
> connect() is still allowed, since __inet_hash_connect() only rejects
> unhashed_state =3D=3D TCP_LISTEN. This matches the failed listen() follow=
ed
> by reconnect that the commit message describes for the UAF.
>
> The text after the --- line says the patch applies to 7.3, 6.18, 6.12,
> 6.6 and 6.1 with a 3-way merge. Unless stable also picks up 404381b4f105
> from its Fixes: tag, a backport that follows only the listed
> prerequisite could ship an incomplete fix.
>
> Could the Cc: stable line also name 404381b4f105? Could the commit
> message list inet_twsk_hashdance_schedule() as one of the places that
> record unhashed_state?

I listed 8cc3aef0cb19 because the patch won't compile without it. All
supported stable branches already have 404381b4f105 anyway. I would
not respin for this.
