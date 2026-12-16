Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797449591;
	b=QxjS6atN2HiUxImcyiDHLgCtcofm4Ej+3X3L2sryS9m9PI3St+OoZivqEoglYgaq4xeh
	 Bgw1T0YImjtNPkKBV2iEzB6o5vTUj9V7tAIuOIqY7tSAamoNGaLQ47ryd7FR3+PT8gupy
	 QYntzEtcD5kRefhSKfqt8wsetUOUsrQdz/drOvyrBtm2G08VcATmi6tu98V64q7uNnA36
	 loh4n2SrGlJ5ysLbwOdzWO+nsQf+nqseP1LRqxTPi+qIrr2YdMD0vXika9qk7BkSfLYuA
	 zkLynWvaqHHmmoB0GIh799IY5nBt6D80+kfpPdyCh3QIbbotiflQorL1AWyR2e8EfBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797449591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=abJ7GYZevZkY+aMQcLr+/x/BfbQF3VUJhYYQ9HOcBAE=;
	b=aCLiRdw4yMmcvQzSqNfrdX9JjaFuWk+Q2KOuudBF29laRGkHXR5YZ3umdYLqDf7S2FZ+
	 D8lBGRqTJnKS4B60Ol0AFmIYFwDatLTJd0ENE9sdc7gjol/mCx1KWxuQf3xaBx3upHUqR
	 4dTIRbIc2mMaNggpue4OAhhsb+wSJLsfq5AmCLW4du+6jSCYj2U4I1u7KcCLvU/aU+2nK
	 uZbd+B6yQ7cxQjYTp0AkUyTpy8u9L/lKBLza4o7K20PyEYbEU5pO6mzcU9Cck/2ngx/+a
	 Fvr+D61GjsL4GRjrwaDfbjE9VOpaTLs8aUOTd/m9b6gGOMLDGX+yOpVSSv9RGPs8x+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=3GrLtfOk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A7A606A31D
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 19:33:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=3GrLtfOk
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso1455133e0c.0
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 11:33:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797449589; cv=none;
        d=google.com; s=arc-20260327;
        b=j1b0gEW8D6ygZePNoAZrNFAXuzfj65zvAv9OZfM75eZbcMLVIqpGUjWhmG1CIGWah7
         f7F+4gSUHDRNQPQ1Batp5/e3HLzaYx1bZ9dkDg5i6grXcvknvRBb+OZDrmi0IX+RD5Ph
         e4scIPlv/zp16gxPslTnRW9VUk5jT9w7QAs12G6Ts3FlbhMWNd3v302+EA7J4SmSSlhx
         C6JN2fG2wcw4I5QClTexl/ON/MqjvpIsSyqErGbi7jvm4FZxBUixOZB/K6QFnrmLQdiu
         e8V7TZD6QUTFi592SLWbYR84o1QMapyxQDg3XytiG5jcovcDoHpFdG8jxhydPC1vhLTd
         alHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=abJ7GYZevZkY+aMQcLr+/x/BfbQF3VUJhYYQ9HOcBAE=;
        fh=OK+zpul97wxrN9QQxxZzTlR4YkfetZP7Od8GWe1ujDY=;
        b=GuAHEDVo5T1V4W6dBPQ+h3abTnnSPLu05nlUXkV5lix40aGltpS0K3gh+KVsCad22l
         22VKFFsaNDyorHO/R629GM33cEWDdbL5loRgw4FYh0HIFv7JURqFtwQwL8Jdc+2ueg6Q
         yVhgXRV6AqCBwDUUlaIp63LcafCEPMFZOGMKXRngCYSM7M5S8TMZCUj2sIpKSP4R/Q4q
         FPHUleSLTTrWGeMtuSI9UML0LH/KYaBD+mrDjZbg0pqKZtReX/8q2eVWZyfRTiQZV3bV
         r7LLRSLCGQZj1x3IWipRAQrqVhTk6fLUc4JAsUxJ47arjbQ/tuS60eRZUQHpAmOMICgF
         JlUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797449589; x=1798054389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=abJ7GYZevZkY+aMQcLr+/x/BfbQF3VUJhYYQ9HOcBAE=;
        b=3GrLtfOkEaa8KcgXJE2Kj6XmmGALBbFVH++HfzEI9kQfs2Fodahppf0K2477sluMdK
         DFsrViJgquxT/Hf9dRmsGk+hX9ObcIk6gfvfo0ExH/J3ytDajsNXHfBZtev6z9mmvMH2
         YBBLSqDNG26pUnEA0eH6XdagOzzembmw4raYk9UmBM572WCzp/nxU5cBn4cP9jV4RlOg
         dWELUw025Vffb2hBcrLvoO+Oou6FuwBBz7MRG3JB2TDy5UKR9xEIPbYoPRIQOASDoUQ6
         e6ejmj45jFkDkfSFC7uAQPfo5ZHm8VnAYQg2iLOelxOlQiXhBKos8FB+iM0IGQvBQ0/h
         n+WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797449589; x=1798054389;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=abJ7GYZevZkY+aMQcLr+/x/BfbQF3VUJhYYQ9HOcBAE=;
        b=v3SzsKkVc6hPpn7F7w/mWMX9nuwZME9pL7FVJlpynWWYqKnKlgdbcayJEMP4bqseyl
         d8zkwblFZoGqm8spsnTmqUoOMqwI4JiGHnIGAODbCiSMRsMBmG6rm4QzdTQQdKMdhbAY
         2IRS+b7UWnEHu6p46VLjrzaKul0TL7Vw3UDzQuqI2iyJIKBsK9mbhCrQ42cq8ybAKZSb
         TmQr5QQeeyHdUoHg4pUvAWOA+r13zPUmI0g0aRhLi9gjEUd8GRwU8/pDHZrcAUkq0jug
         8APGYR6vCQTwrugaHQ1W47hnGK14D0WhxOSQj4p0UZfvP+Q+nPMPqWoL3Bf28hR/qAWV
         4etQ==
X-Gm-Message-State: AB4q+uGInVd6V75GOqDQliLmgW4fsq1PMIEDUuD3xDSN8umuUkTUHsJl
	+1BWqcF4qnj9qH/IDRDv7gTyneIJg6Xu2Ukvt7plESUnSSt2624C3dVZrxvrYX80lAP0kGOCi++
	R7pQ5SeXaeeVVH42oU+J6+VK6hBb/yW37POdLRlK6FBdAbgMqUzyNwWFG4g==
X-Gm-Gg: AZFdTZc8nsIxIziHGW7ziszUIn86JRGUzz7NxmTU/F43MAdTE1cRAOQgJnOflHQgbps
	UASjqrYFMo8lPRScIaRx7kX9jbOOgDzPV/SgSaIMcNZK33IO5FiwvJaAhjy+cxcmJ0ldwtJWzDL
	ujc/zl9Ybzd5buJ44S93Fv369yACn73r4aaohQWCYgceodCa3++MVTbEp8bZcS8LKfSdTeGYRxD
	doPIn9faN0kc4X8rUMnzl38MVYFPa/jOceKB3BjKdGSGuB4QeED9HMrPfffn1+DWI9cCHOGMLh6
	ITSUpfBJ8YHsaKxKCiltLdN9EaQZGJJCxvlvpnmGTg33LB/ozjtBjA56shyelLyk8C9Eiusd6v+
	T/4qtm4F1IpIfAC1Xop0kKT9nB7bKvUP7fU91TssmeZ+ruRsN/GNs8Arisf2zCM9zoWVDxvYgmy
	cfa1R1lTx5i5Z7l6q2mRHaOw6veetrYKAlBGGKqO1OdRUx5jP7SHQ8Lhk3ERq7OlC9pb+nEN/uq
	UXOYxxCXRfHdj5OsmCWrmmqEsdJtObb9X3H5YKtYB0rJjg=
X-Received: by 2002:a05:6122:3403:b0:5f0:4ded:6152 with SMTP id
 71dfb90a1353d-5f1adc94b5dmr1634944e0c.4.1797449588965; Wed, 16 Dec 2026
 11:33:08 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210184843.1791918-9-rjethwani@purestorage.com> <179727714067.3136.7296911306660721006@kernel.org>
In-Reply-To: <179727714067.3136.7296911306660721006@kernel.org>
From: Rishikesh Jethwani <rjethwani@everpuredata.com>
Date: Wed, 16 Dec 2026 11:32:56 -0800
X-Gm-Features: Aa3M54pZi1Wk5sEYLrLOSfBSbh3OmQrnBCMt_dIe3hwokHOAxc3gmBNAYmOWOM8
Message-ID: <CAKaoeS0qPi_mcVCh7dHaAn+roK8QDjOqdsCaOm3r40no=OOyDQ@mail.gmail.com>
Subject: Re: [PATCH net v5 8/8] selftests: net: test TLS_TX racing with a
 blocked send()
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, kuba@kernel.org, sd@queasysnail.net, 
	john.fastabend@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch, 
	willemb@google.com, tariqt@nvidia.com, skhan@linuxfoundation.org, 
	corbet@lwn.net, sdf@fomichev.me, joe@dama.to, alice.kernel@fastmail.im, 
	rdunlap@infradead.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, shuah@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:39=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] run_send_race_checked() in
>   tools/testing/selftests/drivers/net/hw/tls_hw_offload.py decides=E2=80=
=A6
> - [Medium] selftests: net: tx_tls_encrypted_packets check fails on async-
>   resync NICs
> - [Low] The test assumes one tcp_sendmsg() call stays in progress from
>   the moment it blocks, through the TLS_TX install, until the whole=E2=80=
=A6
>
> --
>
> selftests: net: test TLS_TX racing with a blocked send()
>
> This patch adds a -L mode to tls_hw_offload. In that mode TLS_TX is
> installed on a corked socket while a plaintext send() is blocked. The pee=
r
> then checks the plaintext and decrypts the TLS data that follows. The
> Python harness runs the case five times and retries attempts where the
> server reports that the race could not be set up.
>
> > diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c b/=
tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> > index 7c9bc477fc993..51e1004c96ddf 100644
> > --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
> > +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.c
>
> [ ... ]
>
> > @@ -724,6 +763,310 @@ static int test_pending_record(int is_server)
> >       return test_result;
> >  }
> >
> > +struct race_sender {
> > +     int fd;
> > +     const char *buf;
> > +     int ret;
> > +     int entered;
> > +     int done;
> > +};
> > +
> > +static void *race_send(void *arg)
> > +{
> > +     struct race_sender *s =3D arg;
> > +
> > +     __atomic_store_n(&s->entered, 1, __ATOMIC_RELEASE);
> > +     s->ret =3D send_all(s->fd, s->buf, RACE_PLAIN_LEN);
>
> [Severity: Low]
> Can the rest of the plaintext go out encrypted here?
>
> The test assumes one send() call stays blocked from before
> install_tls_key(s.fd, TLS_TX, ...) until the whole 1 MiB has been queued.
> However, send_all() loops on short counts:
>
> send_all() {
>     while (sent < len) {
>         ret =3D send(fd, buf + sent, len - sent, 0);
>         ...
>         sent +=3D ret;
>     }
> }
>
> set_io_timeouts() sets SO_SNDTIMEO on s.fd. That single timeout budget
> covers every wait inside the blocked tcp_sendmsg() call.
> race_wait_blocked() uses at least about 0.6s of it, and can use up to 5s.
>
> Suppose the budget runs out after TLS_TX is installed but before the
> plaintext has drained. send() then returns a short count, and send_all()
> sends the remainder through the kTLS sendmsg path.
>
> race_server() would then fail with "plaintext mismatch" from
> race_recv_expect(). run_send_race_checked() treats that as a TLS failure,
> not as a setup miss.
>
> With the default 8s timeout this needs a badly stalled host. However,
> main() does not reject -T together with -L, and a small -T (1..4s) makes
> the window much wider.
>
> A small -T can also make the timeout fire during race_wait_blocked(). In
> that case neither the entered flag nor the stable SIOCOUTQ check can tell
> whether the thread is blocked in the kernel or sitting between send()
> calls when TLS_TX is installed.
>
> Would it work to issue a single send() in race_send() and treat a short
> count as a precondition miss? Alternatively, -T could be rejected when -L
> is given.
>
> > +     __atomic_store_n(&s->done, 1, __ATOMIC_RELEASE);
> > +     return NULL;
> > +}
>
> [ ... ]
>
> > diff --git a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py b=
/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> > index 75e269effe791..8423b30f2636a 100755
> > --- a/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> > +++ b/tools/testing/selftests/drivers/net/hw/tls_hw_offload.py
> > @@ -369,6 +369,71 @@ def test_tls_offload_record_type(cfg, record_type)=
:
>
> [ ... ]
>
> > +def run_send_race_checked(cfg, run):
> > +    """Retry setup failures, not TLS failures."""
> > +    for attempt in range(1, RACE_ATTEMPTS + 1):
> > +        client, server =3D run_send_race(cfg)
> > +        if client.ret =3D=3D 0 and server.ret =3D=3D 0:
> > +            return
> > +        if server.ret =3D=3D RACE_EXIT_PRECOND:
> > +            ksft_pr(f"run {run} attempt {attempt}: race not set up, "
> > +                    f"retrying")
> > +            ksft_pr(client)
> > +            continue
>
> [Severity: Medium]
> Should client.ret also be checked before an attempt is treated as a setup
> miss?
>
> On the server, race_server() waits for GO with stall_ok set:
>
> race_server()
>     test_result =3D race_ctl_expect(ctl, RACE_CTL_GO, 1);
>
> race_ctl_expect() turns any EOF or timeout on the control socket into the
> precondition status:
>
>     if (stall_ok) {
>         printf("PRECONDITION: no go-ahead from the client: %s\n", why);
>         return RACE_EXIT_PRECOND;
>     }
>
> Several hard failures in race_client() happen before GO. Each of them
> jumps to the out label without sending RACE_CTL_ABORT:
>
>   - setup_tls_ulp(s.fd)
>   - race_set_cork()
>   - pthread_create()
>   - SIOCOUTQ inside race_wait_blocked()
>
> The most relevant one is TLS_TX installation failing while the send() is
> blocked:
>
> race_client()
>     if (install_tls_key(s.fd, TLS_TX, cipher_type) < 0 ||
>         race_ctl_send(ctl, RACE_CTL_GO) < 0)
>         goto out;
>
> The out label closes ctl and the client exits 1. The server sees EOF and
> exits 2, so this loop retries. A client killed by a signal ends up the
> same way.
>
> There is a second path. race_wait_blocked() returns 1 whenever s->done is
> set, and that includes the case where send_all() failed:
>
>     if (stable < 5 || __atomic_load_n(&s->done, __ATOMIC_ACQUIRE))
>         return 1;
>
> race_client() then prints "plaintext send() did not block" and sends
> ABORT. The server again exits with the precondition status.
>
> As a result, an intermittent setsockopt(SOL_TLS, TLS_TX) failure during a
> blocked send() gets retried until a clean attempt passes, even though tha=
t
> is the behaviour under test. It is only reported after three failures in
> a row, and then as "TLS not tested" rather than as a TLS failure.
>
> Would it be better to retry only when client.ret is also
> RACE_EXIT_PRECOND? race_wait_blocked() could also report a failed
> send_all() as an error instead of "did not block".
>
> > +        raise KsftFailEx(f"run {run} failed\n{client}\n{server}")
> > +    raise KsftFailEx(f"run {run}: send() race not set up in "
> > +                     f"{RACE_ATTEMPTS} attempts, TLS not tested\n{clie=
nt}\n"
> > +                     f"{server}")
>
> [ ... ]
>
> > @@ -369,6 +369,71 @@ def test_tls_offload_record_type(cfg, record_type)=
:
> >      run_tls_test(cfg, record_type=3Drecord_type)
> >
> >
> > +# This server exit status means no TLS data was checked.
> > +RACE_EXIT_PRECOND =3D 2
> > +RACE_ATTEMPTS =3D 3
> > +# Even a valid setup can miss the race.
> > +RACE_RUNS =3D 5
> > +
> > +
> > +def run_send_race(cfg):
> > +    """Collect both helpers even if one fails."""
> > +    port =3D rand_port()
> > +    with bkg(f"{cfg.bin_remote} server -L -p {port} -4", host=3Dcfg.re=
mote,
> > +             exit_wait=3DTrue, fail=3DFalse) as server:
> > +        wait_port_listen(port, host=3Dcfg.remote)
> > +        client =3D cmd(f"{cfg.bin_local} client -L "
> > +                     f"-s {cfg.remote_addr_v['4']} -p {port} -4",
> > +                     fail=3DFalse)
> > +    return client, server
> > +
> > +
> > +def run_send_race_checked(cfg, run):
> > +    """Retry setup failures, not TLS failures."""
> > +    for attempt in range(1, RACE_ATTEMPTS + 1):
> > +        client, server =3D run_send_race(cfg)
> > +        if client.ret =3D=3D 0 and server.ret =3D=3D 0:
> > +            return
> > +        if server.ret =3D=3D RACE_EXIT_PRECOND:
> > +            ksft_pr(f"run {run} attempt {attempt}: race not set up, "
> > +                    f"retrying")
> > +            ksft_pr(client)
> > +            continue
> > +        raise KsftFailEx(f"run {run} failed\n{client}\n{server}")
> > +    raise KsftFailEx(f"run {run}: send() race not set up in "
> > +                     f"{RACE_ATTEMPTS} attempts, TLS not tested\n{clie=
nt}\n"
> > +                     f"{server}")
> > +
> > +
> > +def test_tls_offload_tx_send_race(cfg):
> > +    """A racing plaintext send must not leave TLS records on an unmark=
ed skb."""
> > +    require_tls_setup(cfg)
> > +    if 'Tx' not in cfg.tls_hw_directions:
> > +        raise KsftSkipEx("send() race requires DUT TLS TX offload")
> > +    cfg.require_ipver("4")
> > +
> > +    stats_before_local =3D read_tls_stats()
> > +    stats_before_remote =3D read_tls_stats(host=3Dcfg.remote)
> > +    nic_before =3D read_nic_stats(cfg)
> > +
> > +    for run in range(1, RACE_RUNS + 1):
> > +        run_send_race_checked(cfg, run)
> > +
> > +    cfg.wait_hw_stats_settle()
> > +    stats_after_local =3D read_tls_stats()
> > +    stats_after_remote =3D read_tls_stats(host=3Dcfg.remote)
> > +    nic_after =3D read_nic_stats(cfg)
> > +
> > +    check_path(stats_before_local, stats_after_local, 'Tx', 'DUT',
> > +               require_hw=3DTrue)
> > +    check_hw_crypto(cfg, nic_before, nic_after, ('Tx',))
> > +    check_path(stats_before_remote, stats_after_remote, 'Rx', 'Peer',
> > +               require_hw=3DFalse)
> > +    ksft_eq(stat_diff(stats_before_remote, stats_after_remote,
> > +                      'TlsDecryptError'), 0,
> > +            comment=3D"Peer: TlsDecryptError expected 0")
> > +
> > +
> >  PENDING_KILL_WAIT_S =3D 5
> >
> >
>
> [Severity: Medium]
> Does this check hold on NICs that resync TX asynchronously?
>
> In race_client(), TLS_TX is installed while the plaintext send() is
> still blocked. tls_set_device_offload() therefore passes tls_dev_add()
> a start_offload_tcp_sn taken from the current write_seq, which falls
> in the middle of the plaintext. The rest of the 1 MiB plaintext is
> queued after that point. Those skbs are not marked decrypted, so the
> driver never advances past start_offload_tcp_sn. The first TLS skb
> then does not start at the sequence number the driver expects.
>
> nfp and funeth both initialise next_seq to start_offload_tcp_sn. When
> nfp_net_tls_tx() or fun_tls_tx() sees an skb with a different seq,
> the driver does three things:
>
>   - encrypts the skb in software with tls_encrypt_skb()
>   - bumps its fallback counter instead of tx_tls_encrypted_packets
>   - calls tls_offload_tx_resync_request()
>
> The remaining segments of that record see the resync pending and also
> take the fallback path.
>
> The resync itself only runs from tls_push_record(), when the next
> record is pushed and TLS_TX_SYNC_SCHED is set. race_client() sends a
> single RACE_TLS_LEN (16384 byte) record, uncorks and waits for EOF.
> No further record is pushed, so tls_device_resync_tx() never runs.
>
> On these drivers tx_tls_encrypted_packets would stay at 0 across all
> five runs. check_hw_crypto(cfg, nic_before, nic_after, ('Tx',)) would
> then fail on hardware that is behaving correctly. Both drivers expose
> that counter, so the test does not skip on them.
>
> Would sending a second TLS record after the uncork be enough to drive
> the resync and get some packets encrypted in hardware? Or should the
> NIC counter check be relaxed for this case?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261210184843.1791918-1-rjethwani%40purestorage.com

pw-bot: cr
