Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797385332;
	b=1YZeImanTRVz9bAWv0T5VYo73D0QQgNS5v/CWQiqqBtM7vaihzyuxjDorWZGisn2Ci1r
	 7L1/Icv4tkJh7CiN6ljsgyKN+T5u3ZX2+Kp+0aUMiD/6WsREEe/9kAnNP8AOn8L/1pJRW
	 +BVJsy3+NeERWUTJ8C6lONxeXNC1wr1eLG6THzIRP6Nd3a9za4ZP/V/YGasZyWAQxCYgt
	 p/RYDfruvSSSPcIdMlUt/5Zkeg8zKXnWZqlWqJ0125kireGPjZZBPSOsSj3hKGaP66kex
	 l+yOxMoDHM9bBuEPZtog0GpMnCRD0OjTGnTNnEF7euAHJfp8ZaoX09/FOBaNTGAdskA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
	b=WfWSrrUaW81WmP/PA0OYy3ez+w7VYTjW9XGbcZUVEfMQeHMjNFVCyNhWCnCkF3Nb6EVc
	 xGVffvFnkd8kqVTU5tAGbZh1MFKZm0ynjv41wcJnHYeKgGonI9iBsaBE7AW5vDzi1G8ZH
	 qt8srvOld3bwSjkjL837MRgvavT4ueQKBi772SCF8zo+7e1RKHhWzjCv7E+mlvBHG0/pA
	 SprH3Oguc0ti8KwKXRwUWYTvcxAJjJ/p/C6Ol3gwVIv6Q6D/IwFQB+wFZSNJNRCtTtKRK
	 XyGzp7QSjih4gdqHANZVb91TlPf2kinCopRRnKfzZVbfX9HAT02CRFqm6R6qUi8n32w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnaWBPE4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5838606A6A2
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5838606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SnaWBPE4
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1564618c88.0
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 17:42:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797385328; cv=none;
        d=google.com; s=arc-20260327;
        b=grIkNxaeTXk3l/RDEEsjJMf2bm/s7yXd6y1+2IZwfThC5mlYkxuGO+jf1Qgmf3hNJc
         3heLZV4pgAH0Obe9h71JZqL1cxKZ0LbH8xtIDA6C7GA0V30ZWO+yFbmnx7HSF+A7dosj
         W4geHbHq2OnT1hTmPiQgVqlktBFz01BTLSYlpLjEOTzGbl+WegAh9dISAVtQlOmdtNbd
         WULo2ZYAWurotjA7LhUoSMDNL30nY8ZSFILKcoE7T+/EjdqRynpM7zDs2UUOajHCZXhz
         plmzH8FuQBPg2zFukFeNfMW3KpKiAqdrHq86ZcJdGra3Jjad/qvvSGitmHbpxFViaow/
         m3QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        fh=HVETIUtgB1LcNtZAZczz9FZE2FlujLtH5RV4EC6yyKc=;
        b=hTjuJ+c1qDFzqTqav1w5Dk32vINK8Zc8fOs72SlM/n0CerlkEn0ZMiETk4jKzmyWJN
         AbIzxxmmHaTvPCBzjX3HXH3t+6TCxuurOC4UUa8wD7vM//d+o03svehrKb/l+tIdkF4X
         EwnF9/ylDlCtcVwaFZ8quoDa5500BRcFReJOWTklMj/ReB2+4r+f+fEPq06OYgTXfgog
         5Ne5hXFR/2lEhexy4eFQ1CFsf1GKuH23L1Nkp8wimIc/9guiHQe3pE3Zq+PMWxdiv3rY
         mYfEW19yMKf4leVXLMHwugOeUqta/sLTN7Li9MWRrlxG3WN8kvI4gipIvT9cDe/ncIAR
         HtQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797385328; x=1797990128; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=SnaWBPE4etOZVU94R3BE5owS6529nQC3GOMesZ3zuLXvZQiYfBtksRfmR5xFup0Le4
         iMRkjz5riQc6af2k2EYqOMSPCiwGGHJFNvJHNvSJYyzoBx3eIQJ5UFJ6d+3JneYuWM53
         5ritT667wbJ43yVW0aKLklZW0WKPZUVeF9dqg1+loS5dZ9Q0kTT3JKLNZvb1ubGS6tRG
         b4rKk6GkEfSDoUnE/2bQzmGcGjO50R/jM9prbsENeIy+LQ9RfniL6cCOxraiddlizUKZ
         0tzTDKaSYbOS78DR8hLhz+1N7S0Q+QFcf5TTm2JT2v063YT8FFWLsT8Fhz4ydH+tDPCP
         +rUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797385328; x=1797990128;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YLcHq9sYkHZ2Q1IRv45rRtKRazgrMI48y9HPLMcpnbA=;
        b=a+e6q84bZ4aPZW1hh82tlRnGICfnd5wtsg2ny55cI3g2/w5Ox456DssHd0PqSdZXBk
         5BaKUPcEfW8ukP6L08dDt+u2ruD/O05Bk/q8GrlmPMQTZaiXteDph/AOYnwb2mbV7T7n
         W7oEFEsIdr9ElZAt9933K40uGwEnrkSO1q8jCobAYSJOIstyPXnDT8OdEsNr3B9xJ/cD
         vg1LeRmDBlgzY8MU1EpbV2Qyfw8TxNqqM8sURc5/lfRy2WU4mIkLXQeUNZa1JRjLHMkt
         KyFEgbvL1fps7FHRrbeo2OoWDuc5hIYvaG65ofJLYOpvvQbeLWc+osQXPzQwyfBZQJPm
         Cb9g==
X-Forwarded-Encrypted: i=1; AL+hErFvfSWE6aMj6yoz5MRpqZ2tHwTTaCDj8JKZesC1uFFqSbQrt9daszSUmAkCrdVwaESrEwVMZYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmqEHUlP32BhovDeqO2qwydKAiVbCSoI0ydFezmA+Fe5URdk+X
	mqph0baQQSKzlESkjJl8uBaHiJbdd0s9LoNICTC7RULtiIroPEuDSQt9XkgsZMDA3TpDHW+bKMC
	tCjRP7FoQObzEVmeGGiZ04sc8AN3Ypg4PIDAZSZb8
X-Gm-Gg: AZFdTZf9PEVcuCE82pZtw5PDxHK4A2/4BpKDnepfOCiscrdqNWSwwZC2Qe00/yeBlxF
	Jf86waMD9J+y+PXlJFtkDNVnIv6Bn7f/MN9gtC7BYJ/JeRbZqpAf39RSz9k4jloZ3RvBr9UJbcs
	pePsbThxSCpcUmqgd2f61DHFIQWp5Gl+to9+0Yg3FHxPwaTLf7gqkKDCaUctJE/uOKrBrhhMRCC
	Z+xf/+VZReXl1LlhQIxRoXNIepi76ziW3fymtfmCyL8P4GK26Jhnp052Zs+AyghQxpluIJ/XrXq
	0OcEbM+bYOf1muI+/gUlLyKclddtp0OgWsTpszbYqni8ejViAtZ96Nz7Bc9SvlI9LtTkD7F9hyE
	dcUrF1CILj09yhMOZdX1ohPJnWYh8Ev9RALeqBqO148NQw+bRWqWru7C9cOvMtTsOWpUNC0Ze91
	y4LWTVSsCgaQTK8lk8df25j88SLlmJf3saJOfrGO7OI5l/Pd3xCO4uTG9uKxp2A8wdw1+sPyrs+
	z+K+vg38TP1aIZA75HkWHk04PyAw5A=
X-Received: by 2002:a05:701a:cb8d:10b0:1b6:1ee8:4460 with SMTP id
 a92af1059eb24-1b8eaf7073dmr617477c88.9.1797385327151; Tue, 15 Dec 2026
 17:42:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207171102.3101477-1-bestswngs@gmail.com> <179683635216.3148.3502435503695202801@kernel.org>
 <willemb.2173878dbfddf@google.com> <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
In-Reply-To: <CANgPUi19__NT_bkjWhDvHEcoxyNSf3529uoMjAGEdp9iW7bOCQ@mail.gmail.com>
From: Kuniyuki Iwashima <kuniyu@google.com>
Date: Tue, 15 Dec 2026 17:41:55 -0800
X-Gm-Features: Aa3M54qQ-srwkFBuypkbOQ0ktK3lHbXT7DawZpwg2XpklE34VbQ4U2cRbO4n2F0
Message-ID: <CAAVpQUC_7Rcv+B5Z46aa-T+DB0ZhXcXM=fyv3U-aRTJmX8ws2Q@mail.gmail.com>
Subject: Re: [PATCH net v3] net: move security_sk_clone() out of sock_copy()
To: Weiming Shi <bestswngs@gmail.com>
Cc: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	ncardwell@google.com, matttbe@kernel.org, martineau@kernel.org, 
	geliang@kernel.org, marcelo.leitner@gmail.com, lucien.xin@gmail.com, 
	netdev@vger.kernel.org, mptcp@lists.linux.dev, linux-sctp@vger.kernel.org, 
	bpf@vger.kernel.org, co+c4bff1ab7d214997@bugs.sh, xmei5@asu.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 8:35=E2=80=AFPM Weiming Shi <bestswngs@gmail.com> w=
rote:
>
> On Tue, Dec 15, 2026 at 10:02=E2=80=AFAM Willem de Bruijn <willemb@google=
.com> wrote:
> >
> > netdev-bot+sashiko@ wrote:
> > > Thank you for your contribution! Sashiko AI review found 1 potential
> > > issue(s) to consider.
> > >
> > > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 =C2=B7 Low: 0
> > >
> > > If you believe none of the issues are legitimate, please reply to eac=
h
> > > issue of Medium severity or higher and explain why the AI is wrong.
> > > If any of them are legitimate and you plan to respin, please let patc=
hwork
> > > know by including "pw-bot: cr" as a separate line at the end of your =
reply
> > > (one such reply per series is enough).
> > >
> > > - [High] The patch moves only the lsm/sk_clone_security call site.
> > >
> > > --
> > >
> > > net: move security_sk_clone() out of sock_copy()
> > >
> > > This patch takes the security_sk_clone() call out of sock_copy(). The
> > > call now happens once the new socket is initialized, in
> > > inet_csk_clone_lock(), mptcp_sk_clone_init() and sctp_clone_sock(). T=
he
> > > goal is to stop a BPF LSM program from creating sk storage on a
> > > half-initialized clone, because sk_clone() later orphans that storage=
.
> > >
> > > > diff --git a/net/core/sock.c b/net/core/sock.c
> > > > index 5ed63d2d8976f..71096e2700317 100644
> > > > --- a/net/core/sock.c
> > > > +++ b/net/core/sock.c
> > > > @@ -2262,7 +2262,6 @@ static void sock_copy(struct sock *nsk, const=
 struct sock *osk)
> > > >
> > > >  #ifdef CONFIG_SECURITY_NETWORK
> > > >     nsk->sk_security =3D sptr;
> > > > -   security_sk_clone(osk, nsk);
> > > >  #endif
> > > >  }
> > >
> > > [Severity: High]
> > > This moves the sk_clone_security hook. Can the same use-after-free st=
ill
> > > be reached through lsm/sk_alloc_security on the clone path?
> >
> > Please respond to or address the sashiko finding.
>
> Sorry for the late reply.
>
> In v2, Kuniyuki suggested dropping the sk_prot_alloc() changes and
> blocking bpf_sk_storage_get() from those hooks in the verifier instead:
> https://lore.kernel.org/netdev/CAAVpQUDdvhwZDaji2e8HgeBzC9Gwp0Gjs0g0nPjhp=
UkFV0=3D1QQ@mail.gmail.com/

Sorry, but I meant to forbid both _clone() and _alloc() hook"s" ;)

Since sk_storage_get() has never worked on the hooks, no reason
to support it unless there arises a real use case.

>
> sk_alloc_security and sk_free_security are already in
> untrusted_lsm_hooks in kernel/bpf/bpf_lsm.c, so we can reject
> bpf_sk_storage_get/delete for untrusted LSM hooks in
> bpf_lsm_func_proto().  I can send a separate patch to bpf if needed.
>
> Thanks,
> Weiming Shi
