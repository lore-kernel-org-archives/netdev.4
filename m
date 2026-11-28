Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795875284;
	b=OTfDXz9LkQI8h8w9Ro6YOXAvpm3eNJ5MGH0IyTT1Y+ua9CxHLFExArfTLEimD8/4dLA8
	 MEr4iG1El9ucwMJno8CzDUW0mVP5z3klszKG3hK/abNEo1dWsSxptAqCkuwxjBycUk5+6
	 PgTy/Vb6oWTEnzoxQ2qc5AN2O3PhAZdZy4WBAZP+N/F86peeJ0roVGW8Zxqln2NhfPcVP
	 wQOjhdBXHLhaPI9/hAKXzabPwZ5bXWEnGXJ2fSLf7TjcsmqSR0XUz4ZGrhemMDg7Fw/HI
	 IfrzzHf3E1Thij2qH6aS48dd/IzoouhDdR3H4bsm7hFrmy3cFEuZ75i16NxLSOY+iIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=rOauTRXpfAl1cQb2b6UHFRH4cLnBi+oZ9UM5HB36AiA=;
	b=OQt9oU5HdrTMc6swMOVlqDJ9UuBxWfgLDv5aI4KCvMiZ+gHi3Xfh7eASNqZFOB/7vcPP
	 vQuodFqUXVd1LNrZOr0B6GVv61uymwt4X9/IN3u3l5QbDGnR7nXwQD5qgrt5WViQC+NrO
	 FfwrYbbC+N9E5yHBLfRCudEHxY6g/4rPX8WFtx24v5WSUKhwBEjJ5cILPiDZ1yegr0SqO
	 7gjvKR4ppFJ3SbKQn3g5D8ExWPTO7mVB/1ww3d2VnNUjoVNAqdewmqelEnxQtgkal70OU
	 CGKpaPO2YUvqUYA/8BfjYC4vQHDq1o7i0kviO6WmXxXi56yX1dE5ZnmMBleTrJpcGbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=OZBu5gIQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06A4606A31F
	for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 14:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A06A4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=OZBu5gIQ
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db6d4054eso9657955d50.1
        for <netdev@vger.kernel.org>; Sat, 28 Nov 2026 06:14:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795875282; cv=none;
        d=google.com; s=arc-20260327;
        b=e3dBMNnPug7p2WmA4m98W3jNgJs1BdRh6pRR3G3pkNIoxhcfOetN02pG86As15u3I0
         gmn5lqzcgfAdqEChxoE/Cgk8T1g4erMX48oCdYE4pDwbNajcKz5ODB3AtS4g1S2/y0CJ
         Esbx8RUCfq7SQejPltme/kKIRvlRXov/jcH8OJqgJjRECSuJBeWtQAGUCHr07EMcxiqG
         HJSB+fORxS4MzSjY1Vk7c6itQyjot7W68HVmgJhG0V0RtzIg1PZblJoqQ5P7/p9ZcqJG
         9q0dMwmSLk/MZ9NZs0dVcE7fFuxI0BR8AmHAqc1eFTUZCtcGNQWnZtDmu27JmwoM/KtR
         H7SQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=rOauTRXpfAl1cQb2b6UHFRH4cLnBi+oZ9UM5HB36AiA=;
        fh=ILKT8xXw+9zTkprEWF9pmdRxyLWmSImgc6vgNb0wb8s=;
        b=H9ktqJCINUIyvqYzEre6fmOMgpqBicgp6uyKgipysCfHHh2K1UpE5ODP76hj7qn+Jn
         /5TX9B4TVU8dgH3BtdmalaiwxlgjKF5XPvc6M5n6Yofk3IGpXWOQ9EqmzGrHUsbPhAdC
         orHKrje+tK18AMKOMsvFeba46Co4XZVAxGTee2xEdvbmyumcOmyvbkReg5wktTxCKvHd
         1HZRWZYfio14uphkvmadLBSrjsMPH1/ELFVw1Fp7jfuuqe5ll/PWT5W2F0POAfvhuQO8
         hgNDeWncBlyc2m8iBYlJlAsSmcPaRyM5mLhXlOf+fqLeNb7TFO1x709/E9xb2Je8KgW1
         MrmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1795875282; x=1796480082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOauTRXpfAl1cQb2b6UHFRH4cLnBi+oZ9UM5HB36AiA=;
        b=OZBu5gIQfLKPa4G4AId5/i2J0p+25igpjP2mMHrkojieu47zodO/Cn0p5hJiHeBLxT
         9K9hHC8qqxsWZVZwbpHE0IdamuWbp9oDroa5LjLDzR5V5OS9C78Egq8KEBqWGKx8HxY/
         NIwqyROldFD8c8NqaysJRxeeQwWpFA+F1LDAA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795875282; x=1796480082;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOauTRXpfAl1cQb2b6UHFRH4cLnBi+oZ9UM5HB36AiA=;
        b=vgTefFH9y0jQnECLDOcqKJ7O9W/tReIkJcoVydEgCsBxxxcqbCUnKtYGfhYCKYxD8C
         e4AKDpHzHBD/Mmu2vO3F2TaH+Fz4QEuBd+WIohH9lzpgCS4InH4b1anbCy5iubqi1OAU
         /t9MGs+InoRiQ5t2KF35MC8Z+2VfWAF/HuIMZIVpBOUdLCuvh43OBggYcmKXKEtGG8Zi
         s5Aa1Ld+abxBIzJ3WeNfUke1/eIfYAYfolQ1iSrmxg+WU7gHs2ibzsRPAM2cM4Cetq8h
         qTKiKkOgZQUmkfSAMuTnlKX7C4hJdvyAEMEAJInCxmVE1J/WN+UObMtvxUKZTSOPB4ul
         iTQQ==
X-Gm-Message-State: APuU4Z+KPI3qm9C+CAYOKQLhzZ4HBYUT0gGoKiusm44nh191DR0nJ6RP
	SkQq+hymCvpFvGN9oZMMQG5WFfrYv5GIXbtjf3iTE62opepJGU3z+SA1cJkwezwT+dxdUyk5eAr
	GPwm9mIClkRCNbdrhDyiR40ycO3fh7PMQG2EgmnHBsg==
X-Gm-Gg: AZFdTZfp8qpbOz9/ZSksUAFb16cvIg5V0+hug7goLJSw3ZOk7I8sepQCjqNIpljnrBe
	OII3Mz5suqBnW9y2YsZ4hMRItIHN5Mt8NBb1LID6ZB1Z9dSqngLB/sTYk+3tIgLcqBlmTCuHnkX
	BJxVVRVwi7AJ6IHLPRaxt9SAJjivAi+P5TtHEufrobziDhE8guY/RtYeZJbfXQZCh6HeiBMKPyQ
	oDS3wPgkNKA1ZhwtO9MBePubJ/XaACjr4+CNHLpJ2i1HFVa5hCQPLEyhD11ctL4aWfD1Kn0p7a+
	U9iX6ujR8GurGVIOiM12migM0wMHgIRn7LVhLY3D6rr3W2EJR9/VHqzJoiPiu6iyKDE19Lpwp+h
	l3uxsY4drYDWYepjspvb/bcSRv4PgV/WpXwrS4UFcVofD8CDhVu3h692DSWADfPbWSQViCFjj4U
	V5trQRLAeB4RDWlGAOSjHBtiUwDjCSU1fdxaWrK5hLmC8CtEJDuvb/X2BwRVVKClPNXwHPxnO5L
	xi6g295hMjSxpJ/5hqXqsID9dLDQRjNc9C3
X-Received: by 2002:a05:690e:408a:b0:675:617e:6c2d with SMTP id
 956f58d0204a3-67df43cf4b2mr16747819d50.25.1795875282455; Sat, 28 Nov 2026
 06:14:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 28 Nov 2026 06:14:41 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <179586681082.3135.2680031921481682331@kernel.org>
References: <20261127-ktls-close-c-v1-1-1470bb718a8d@certik.com> <179586681082.3135.2680031921481682331@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 28 Nov 2026 06:14:41 -0800
X-Gm-Features: Aa3M54rHj7SXeT5oUIXVULedzmgqKwF3JukGuNFmKuMJC8zjuHN8wHQm2hGUXeM
Message-ID: <CAFaZ9epzFiO376rNxHaYOcTvPiOgwsiS6W6Y8QQ9eeRf5q-frQ@mail.gmail.com>
Subject: Re: [PATCH net] tls: use non-blocking sends in tx_work_handler
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, john.fastabend@gmail.com, kuba@kernel.org, 
	sd@queasysnail.net, davem@davemloft.net, edumazet@kernel.org, 
	pabeni@redhat.com, willemb@google.com, horms@kernel.org, vakul.garg@nxp.com, 
	jiayuan.chen@linux.dev, syzbot+ca1345cca66556f3d79b@syzkaller.appspotmail.com, 
	security@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, 28 Nov 2026 11:53:30 +0000, Sashiko wrote:
> - [High] Incomplete fix: the TLS close-time flush can still sleep forever
>   in a system_wq kworker.

Agreed, and it reproduces. I put the kTLS fd in an SCM_RIGHTS cycle
after an interrupted send and let unix_gc free it. On stock and on v1
the delayed_fput kworker sits in sk_stream_wait_memory(), and a later
deferred fput waits behind it until the peer reads. v2 uses
MSG_DONTWAIT for the close flush when it runs in a kthread. Records it
can't push are freed with tx_list, same as when a signal interrupts
the flush in a user task, and close() from a user task still blocks
as before.

> - [Medium] Lost reschedule (TX stall) after the worker gets -EAGAIN with
>   empty TCP queues.

Agreed from the code. I didn't hit it at runtime since this UML setup
only has sync crypto. v2 checks tcp_rtx_and_write_queues_empty() after
-EAGAIN, still under the socket lock, and requeues the work one tick
later. The cost is a retry every tick while TCP memory stays exhausted
with both queues empty.

> - [Low] Commit message inaccuracy.

Fair. The wait is only unbounded with an infinite sk_sndtimeo. The
saturation test reset SO_SNDTIMEO to infinite after the partial send,
and v2 says that.

v2: https://lore.kernel.org/r/20261128-ktls-close-v2a-v2-1-68a955cbbbcb@cer=
tik.com

Thanks,
Dickson

pw-bot: cr


On Sat, 28 Nov 2026 11:53:30 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] Incomplete fix: the TLS close-time flush can still sleep forever
>   in a system_wq kworker.
> - [Medium] Lost reschedule (TX stall) after the worker gets -EAGAIN with
>   empty TCP queues.
> - [Low] Commit message inaccuracy.
>
> --
>
> tls: use non-blocking sends in tx_work_handler
>
> This patch makes tx_work_handler() push pending TLS records with
> MSG_DONTWAIT instead of the per-record flags saved from sendmsg(). This
> stops a system_wq worker from sleeping forever in sk_stream_wait_memory()
> when the peer keeps its window closed. The close path flush in
> tls_sw_release_resources_tx() is unchanged.
>
> Link: https://lore.kernel.org/netdev/20260227063231.168520-1-jiayuan.chen=
@linux.dev/
>
> > When a
> > blocking send returns early (signal or SO_SNDTIMEO) and leaves a
> > partially sent record, the work handler pushes the rest with blocking
> > flags. If the peer keeps its window closed, the worker sleeps in
> > sk_stream_wait_memory() with no timeout.
>
> [Severity: Low]
> Is this accurate for the SO_SNDTIMEO case?
>
> Before this patch the worker pushed with rec->tx_flags, which do not
> include MSG_DONTWAIT. tcp_sendmsg_locked() takes the wait time from the
> socket:
>
> net/ipv4/tcp.c:tcp_sendmsg_locked() {
>     ...
> 	timeo =3D sock_sndtimeo(sk, flags & MSG_DONTWAIT);
>     ...
> }
>
> So the worker inherited sk->sk_sndtimeo. With SO_SNDTIMEO set,
> sk_stream_wait_memory() returns -EAGAIN when the timeout expires, and
> tls_tx_records() treats -EAGAIN as non-fatal.
>
> The wait has no limit only when sk_sndtimeo is infinite at the time the
> worker runs. That is the signal case, or SO_SNDTIMEO cleared after the
> partial send. The 20 ms SO_SNDTIMEO test in the notes would only match
> this description if the timeout was cleared afterwards.
>
> Could the commit message say more precisely which configurations hit
> this?
>
> > diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
> > index 226e0f176fdc8..16dcd134e572f 100644
> > --- a/net/tls/tls_sw.c
> > +++ b/net/tls/tls_sw.c
> > @@ -2428,7 +2428,7 @@ static void tx_work_handler(struct work_struct *w=
ork)
> >
> >  	if (mutex_trylock(&tls_ctx->tx_lock)) {
> >  		lock_sock(sk);
> > -		tls_tx_records(sk, -1);
> > +		tls_tx_records(sk, MSG_DONTWAIT);
>
> [Severity: High]
> The commit message says tls_sw_release_resources_tx() "still calls
> tls_tx_records(sk, -1) from process context". Is that always true?
>
> net/tls/tls_sw.c:tls_sw_release_resources_tx() {
>     ...
> 	tls_encrypt_async_wait(ctx);
>
> 	tls_tx_records(sk, -1);
>     ...
> }
>
> When a kernel thread drops the last reference to the kTLS socket file,
> __fput_deferred() hands the file to the global delayed_fput_work:
>
> fs/file_table.c:__fput_deferred() {
>     ...
> 	if (likely(!in_interrupt() && !(task->flags & PF_KTHREAD))) {
> 		...
> 	}
>
> 	if (llist_add(&file->f_llist, &delayed_fput_list))
> 		schedule_delayed_work(&delayed_fput_work, 1);
> }
>
> An unprivileged user can set this up. They put the kTLS fd in an
> AF_UNIX SCM_RIGHTS cycle and close every fd. unix_gc() runs from
> unix_gc_work. When it purges the dead skbs, unix_destruct_scm() calls
> __scm_destroy(), which calls fput() in kworker context.
>
> The kworker then runs:
>
> delayed_fput()
>   __fput()
>     tls_sk_proto_close()
>       tls_sk_proto_cleanup()
>         tls_sw_release_resources_tx()
>           tls_tx_records(sk, -1)
>             tls_push_sg()
>               tcp_sendmsg_locked()
>                 sk_stream_wait_memory()
>
> The saved rec->tx_flags do not include MSG_DONTWAIT, so timeo is
> sk_sndtimeo. By default that is MAX_SCHEDULE_TIMEOUT. If the peer keeps
> its window closed, the signal_pending() check never fires because
> kworkers ignore signals.
>
> delayed_fput() releases its list one file at a time, and the work item
> never runs concurrently with itself. Would every later deferred fput in
> the system then stall behind this socket? Those files, their dentries
> and their mounts would stay pinned until the peer reads.
>
> This is the same kind of system_wq worker hang that this patch fixes.
> Should the close flush also be bounded when it runs in a kthread, for
> example by forcing MSG_DONTWAIT or a bounded timeout there?
>
> [Severity: Medium]
> Every worker push is now non-blocking. Can tx_work miss its only
> reschedule when the TCP rtx and write queues are empty?
>
> tls_push_sg() sets ctx->splicing_pages =3D true before it calls
> tcp_sendmsg_locked(). Suppose the queues are empty and
> tcp_stream_alloc_skb() fails, or tcp_wmem_schedule() returns 0. Then
> sk_stream_wait_memory() returns -EAGAIN at once because timeo is 0.
> tcp_sendmsg_locked() then issues the only wakeup it gives for this case:
>
> net/ipv4/tcp.c:tcp_sendmsg_locked() {
>     ...
> 	if (unlikely(tcp_rtx_and_write_queues_empty(sk) && err =3D=3D -EAGAIN)) =
{
> 		READ_ONCE(sk->sk_write_space)(sk);
>     ...
> }
>
> That callback is tls_write_space(). It returns early while
> splicing_pages is still set:
>
> net/tls/tls_main.c:tls_write_space() {
>     ...
> 	if (ctx->splicing_pages) {
> 		ctx->sk_write_space(sk);
> 		return;
> 	}
>     ...
> }
>
> So tls_sw_write_space() is never called. Nothing is in flight, so no
> ACK arrives to run tcp_check_space(), and tx_work is not queued again.
>
> The record, possibly partially sent, then stays on tx_list until the
> application calls sendmsg(), splice_eof or close(), or until the peer
> sends something. Before this patch, records from blocking sends were
> pushed with a non-zero timeo. sk_stream_wait_memory() then slept for a
> short random vm_wait and retried by itself.
>
> Records from MSG_DONTWAIT sends already had this gap. This change
> extends it to records left by blocking sends that were interrupted by a
> signal or a timeout, and to records from blocking sends with async
> crypto. Is a fallback reschedule needed for this case?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127-ktls-close-c-v1-1-1470bb718a8d%40certik.com
