Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469673;
	b=U0hcJsZINqmAN9BtMX49hIO/FCOwywF7qtWBE423rixKFoanIN+2qMrXC3s4/z/ayKe6
	 QQLFLfukNFIlegYe4n0Zi6E1xJvqhsE8UyEHz09Z2rvfOgyVBRpaxqhiNr0LtKihcmAWX
	 ayGMj/hUayxzIufDOoHuaeWBQGfld42CpmNQJSVGh/XeMm2G0K9MXbIyDp3mXi+rAlS4p
	 KuKK0q+n7/krMyqOzaCE5dRG1nD0PrIs1b7JDUrTOkaIl9ZI4ClOJzCZ8jGA6VIJEOiWB
	 v9/WEXNHPWQAFlgAwOp1PiaeMvkB47DDzXrM/l1PwvVoslX8yDg6B+ZVUHduiABct/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dNmY+WAlp8efoI0gWUnW4mgUbdZ3yENsh3DFNUzWEbQ=;
	b=ucRXU9DNqYfYhDYFAJ0rbh5/1SWa7lB3CqUYD6hJ39o+sVIhfRT8A5uSZkhRPbI6og3/
	 KARoxNorkTRuLM+79g+iL+nwTNQZGwaTiHXrPYhFB8GJ2mFtMAURz6GhzPh1KPAQplOTF
	 W7aHJMCXzCkWLITp5O9XnI6RNMYTZdYO4+P44OwOdPgwgg9a7HfQ+Od8ut6A2O2p+A8aQ
	 6HecFBHpU4r9+DqQ2fgvBcyieig9ikwf4AtXA9h1AMXnqosXN5ElSpMjINZ1DglgvtfHb
	 l18s1GfUHtnRraHl+o//THLE2ENtGzF9qqTAIBrw4s4FM/2PXMPLiBJW6OZxqYMcsCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frneclhN;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469C5606A695
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 14:54:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469C5606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=frneclhN
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so647530f8f.3
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 06:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469671; x=1799074471; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dNmY+WAlp8efoI0gWUnW4mgUbdZ3yENsh3DFNUzWEbQ=;
        b=frneclhNAbDKx5m4pHVrfLA7I+W4kgdKtUOu8aRqRhPLJho4Aj0PWNgaCdJEmdmRke
         W6MR0dYTdZuOFIogF9tASZ4lpipPKvXTePFxATN5DNk9mv7XGBWdkM0eqz6DGR1NVpwZ
         DWg9ZOYYtZYR1h6xaffkvkCVA3KVRUeZG3iqc/nREDp/6UKJLqzxKr1gAVAknHgtmnS0
         P4203PNdFy3LtSyFMnqTp++2Y+Ws3zzALOPEofXxJYo3OD6J26Skx4Qt1177Uj5OWfDx
         YDhCHuTnLl8UHalrcjByqQzgHJvg9hNn6Dp0JZb/zp7mmiQPrjDN4IDNMHCCzK6vmICJ
         IafA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469671; x=1799074471;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNmY+WAlp8efoI0gWUnW4mgUbdZ3yENsh3DFNUzWEbQ=;
        b=XkmZUHlbiDWV6OCRn/+qx+bP7Bu0KtnE6aocvFBJaP0Tv8T7JJTJ+pCFUY9ljzNwdd
         ICqe7voqbZqO3GLVapl0/NTueXX+DKh9n2gnoNIhH1rsBDgPmT3qgrx4XSeBdhQqmrWs
         B5AlbI/8UN9sA1MmXTchyojHdQG79ShG+GKLYFMRDoTsmwrvrE21vR+GWJGBImitc7l/
         tj9gjo7XHDRHofU+NtvG4ZkGIMXMaJEDdVg2uvINg1WQTGz2vQohy37KoJwT5Vex4qva
         ELACPUxtLpBYNkN0my0tkVJmGAhQeT4pm88lp5dRz1N9/0c1Ko0dZtPhzNNa2Iey/8ib
         a+Aw==
X-Forwarded-Encrypted: i=1; AL+hErErevUHh7ASb9+xQXbUp01NcjL0yYyGnaWPU3GMLUoc92LNKgGjFbc+OqLLSbvmvH41BboaYzQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSdVCGT5ZBVQAJer0u+AUY6rvt/vMNRl2Ug+OF9IAXf00inRiP
	K+wPwSNdR//mmQj7GcG3LZIj0x+pkmX4pLsm020W8p3v3ajajFdkvzVm
X-Gm-Gg: AZFdTZfNHT/+X0OcyF1K+Ls4MphXznrAiNJUjgsm2Bf85LInYk7uD0Op94dy1TQrv52
	/zA9VEESSQyTQjUnF5Kc2CVe8nYS+Bt6wL5IS8SliPZLvR48MelGBLxVYD+VX/vg85YDyLrQewO
	P2AR3S9echGvv6A2pw1ldPt2jRLtyJV9wQZMH8A/o0S10jK4SiV9vlpSDfahTiAis/U6Pv6jHQn
	05og+5BkVrlckqZ8SGd+DGrjTqmVsz/QalW+33w9hoJkKYM0byGjF5EweomlFgWj+UfrPE8Yomz
	vjTYXdZjX0cTzM4btvAYG3lujV6RLk7KP2otquodRQam+QSCMo5wXcy0VTlV4yZvPRNMteymZTD
	a8CSsU754NKpKR8hO5ld96sGaQEIu35KxSgSHfM7kCcMnZj6Z4+sKsZuHsHrg18/qxkRXjul4rx
	QtXf5phn2opQR+oz383bGoqZ+RnPOra6XMfj9fAt13lSJhPhyKdR6Ql2cjWNkvuegPqTgYwRjVA
	ZuYdPSEL5vTBIf5rZp+qRkQh0/PFLPDrdsZCDfiJsWXvulh67cd4+SFpdAAP0FfnWUAZLPcLTwP
	IwWpOs34piAlY9wQxZ+uLDA8FzIjrtX+N9SpsAvyRgPd6rlCCW4z6Ek1m0Wu0Hn3eLFWEY5oxon
	AiWWVMduVqJqh
X-Received: by 2002:a05:6000:41de:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4effbcc015cmr35267415f8f.15.1798469671326;
        Mon, 28 Dec 2026 06:54:31 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm58628642f8f.50.2026.12.28.06.54.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:54:31 -0800 (PST)
Date: Mon, 28 Dec 2026 14:54:25 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: James Sawyer <jamessawyer@outlook.com>, Eric Dumazet
 <edumazet@kernel.org>, Neal Cardwell <ncardwell@google.com>, Kuniyuki
 Iwashima <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon
 Horman <horms@kernel.org>, "netdev@vger.kernel.org"
 <netdev@vger.kernel.org>, "regressions@lists.linux.dev"
 <regressions@lists.linux.dev>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: Re: [REGRESSION] tcp: loopback throughput down 38% with 4K reads
 since d59fc95be9d0
Message-ID: <20261228145425.2ddaf307@pumpkin>
In-Reply-To: <66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
References: <DU4P194MB29717D76C0E77493B341D365A724A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
	<66eded1a-9192-43cb-aa04-5d1caba5cd4e@linux.dev>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 20:52:16 +0800
Jiayuan Chen <jiayuan.chen@linux.dev> wrote:

> On 12/26/26 6:47 PM, James Sawyer wrote:
> > Hi Eric,
> > 
> > Since v6.16, a loopback TCP receiver that uses small reads is much
> > slower with the default tcp_rmem. I bisected it to
> > 
> >   d59fc95be9d0 ("tcp: remove zero TCP TS samples for autotuning")
> > 
> > This is that commit against its parent ea33537d8292, with the same
> > config, in a KVM guest on a Xeon E5-2698 v3. One sender does 1 MB
> > writes, one receiver does fixed-size reads, each pinned to its own CPU.
> > Median Gbit/s of 20 runs over two boots, and median final sk_rcvbuf:
> > 
> >   read size                    parent         d59fc95be9d0
> >   4K                           30.9  1365K    19.3   331K
> >   16K                          39.0  4015K    25.8   419K
> >   64K                          38.9  7411K    34.1   582K
> >   4K, tcp_rmem[1] = 1 MB       30.9  1260K    30.7  1061K
> >   4K, tcp_timestamps = 0       17.4   329K    21.8   395K
> > 
> > On the slow kernel the 4K reader is only 74% busy and sleeps about 1.2
> > times per MB. On the parent it is 100% busy and almost never sleeps.
> > 
> > Mainline is still affected. In an arm64 guest, 4K reads, 10 runs each:
> > 
> >   ea33537d8292                                   116.8 Gbit/s
> >   d59fc95be9d0                                    70.5
> >   a79543c10b20 (mainline, 24 Dec)                 75.2
> >   a79543c10b20, zero TS delta counted as 1 ms    121.5
> > 
> > What I think happens: before the commit, a zero timestamp delta gave a
> > 1 ms RTT sample, so tcp_rcv_space_adjust() looked at about 1 ms worth of
> > copied data. Now it uses the window based estimate, about 3 us here.
> > In a trace of 12000 decisions on mainline, copied - inq never exceeded
> > rcvq_space.space, so sk_rcvbuf stayed at 128K. The parent is just as
> > slow with timestamps off, which fits: it has no 1 ms sample then.
> > 
> > So loopback was fast because of a wrong RTT sample, and I am not asking
> > for a revert. The smaller buffers are clearly intended, and with a
> > receiver that does heavy work per read, a larger buffer gained nothing
> > in my tests. But here the receiver drains the queue and then sleeps, and
> > the buffer still does not grow.
> > 
> > netperf shows it as well:
> > 
> >   netperf -H 127.0.0.1 -t TCP_STREAM -l 2 -T 1,2 -- -m 1M -M 4K
> > 
> > On a 7.0.14 arm64 guest, six runs each, this gives 57 to 84 Gbit/s with
> > the default tcp_rmem and 84 to 96 with tcp_rmem[1] = 1 MB.
> > 
> > It is not only a VM effect. On the same Xeon without a VM, running a
> > patched 7.3.10 (xanmod), 4K reads get 6.9 Gbit/s with tcp_rmem[1] at
> > 128K and 19.6 with 1 MB. I have no before/after numbers without a VM.
> > 
> > A veth pair between two namespaces does not show it: on the 7.0.14
> > guest, 4K reads give 80.5 Gbit/s with the default tcp_rmem and 82.2 with
> > 1 MB, against 71.5 and 85.3 on loopback in the same run (medians of six
> > 1 second runs).
> > 
> > I only tested single flows, and no real NIC. The commit was also
> > backported to v6.12.35 and v6.15.4, which I have not tested.
> > 
> > Is this an acceptable cost for loopback, or should the receive buffer
> > still grow when the reader keeps emptying the queue? I can test patches
> > and send my test program.
> > 
> > #regzbot introduced: d59fc95be9d0
> > 
> > I used an AI assistant (Claude) for the bisection, the testing, the
> > analysis and this mail.
> > 
> > Thanks,
> > James  
> 
> 
> possible solution is that we ignore one mss in inq.
> 
> 
> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index ac236ec958a8..e21f5fc22f9e 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -1021,6 +1021,7 @@ void tcp_rcv_space_adjust(struct sock *sk)
>         copied = tp->copied_seq - tp->rcvq_space.seq;
>         /* Number of bytes in receive queue. */
>         inq = tp->rcv_nxt - tp->copied_seq;
> +       inq -= min_t(int, inq, inet_csk(sk)->icsk_ack.rcv_mss);

All of time, inq and copied could/should be unsigned.
They you wouldn't need min_t().
Actually I'm not even sure you need it at all.
rcv_mss is _u16 - which is fine for both signed and unsigned compares.
(Changing the type of the variable is what you should try to do first when min() bleats.)
(Just blindly substituting min_t() makes the checks min() does pretty pointless.)

David

>         copied -= inq;
>         if (copied <= tp->rcvq_space.space)
>                 goto new_measure;
> 

