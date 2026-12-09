Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849153;
	b=CAmpptSj55DKSFVlUDuITfjHc7C47f93boJwUjH37PgzLZKMHavgt03HlaGyHnd8aoIu
	 tN43GqwggVcwIwvVFM+dXKm9ZxmvHlcbRhaqV78aP/MWYls8XiJbr5nRu7KD+iyG9r2zB
	 4kA749fB8IGx6JoXcD30c0tFqSnIVcyXmvAIXSkZV2xXGeHb7/f6D+WjQc3/EeMrxa8qd
	 uppVd6K9bZfP3Pb5y4oHqFI+hSa78pAHbPU1t+2NdAibWuB5FuIZiaiW4IQl3Ti8w5bc5
	 c53hHJaqmpjiMsYsRlbHroCaB7t8mgskkfOLv2h3ohD+Yz7/2OJMeZ2KeNFIPH72czw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849153;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UvDm4mok8Z4GIDcgdMSMOKtEoGe1ZZXFGRKLV4D53Q0=;
	b=ALBj59FyfkIvUzjskAHPZBKDO+oTIjJk50QZOKnN+m7xsRX8gnfmkeJoAlq7YcvU919m
	 k53OeO+fkl3RHJJJQzcsfwNvdCgjsFnT4poLEmzSjCKNJ5HxJJ21k8efdxTSQTZC+8WRH
	 +NvViWCNYz1rk3SpuPYHmaHDPLRH6deMYn9gSptuZXS09djPlQvViG81iLuyCRWe69wJZ
	 sXqKkBbd/jUF3e5dmeEWLjr9/7vkOjoL/cviNLqPncBWGlSMSiE8c5fv5gk0ZqpJKUEby
	 /qN5nIkYp57s7HgR2kB2rMM36FYugpPCS+SspTYqPp3yymyEZmlHn8cNZq/1ainmTjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCIHj+XA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588B2606A329
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 20:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCIHj+XA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D6501F00A04;
	Wed,  9 Dec 2026 20:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849152;
	bh=UvDm4mok8Z4GIDcgdMSMOKtEoGe1ZZXFGRKLV4D53Q0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hCIHj+XATVZr1TRoY5Eb/4/XFyZsME06BkADFRImMZ5mYGUI4WtBwf7hLXELpQvtS
	 7u5njcAJNgXcXZtbbX84usLyz3GDg1Ot5fbue0WuvPnJkZ7diLQhnpP09MLgraphe/
	 MyL4zMSfA6Xpg7NU3JU2n1XBWg6AXT+e3Q3QPhko6CQWHgCDE11h6u2EuEf86cILf4
	 Rnwpuj/P/jNWxAUPaR5H1P/8Im+V6zIskfzxXnjvxrb4lQJETDOWVCnMm6/uiibtNj
	 4M8rSexP4ui4GijLJ/16Q4RSEA8Q67EI4v466nKEkCvZUTTFOvcW/tJ9ODCXUETRdT
	 7r5kW1fstylHg==
Subject: Re: [PATCH] net: sendmmsg should count messages before copyout
From: netdev-bot+sashiko@kernel.org
To: shawnq1@163.com
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org
Date: Wed, 09 Dec 2026 20:45:51 +0000
Message-ID: <179684915173.3148.15261106002314999880@kernel.org>
In-Reply-To: <20261207144312.4092480-1-shawnq1@163.com>
References: <20261207144312.4092480-1-shawnq1@163.com>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] net: __sys_sendmmsg() swallows EFAULT and counts unwritten
  msg_len entries
- [Low] The commit message of 'net: sendmmsg should count messages before
  copyout' reads like an email cover letter, not a changelog.

--

net: sendmmsg should count messages before copyout

This patch changes __sys_sendmmsg() so that datagrams is incremented as
soon as ___sys_sendmsg() succeeds, before the msg_len writeback with
put_user(). If that writeback faults after a datagram was sent, the
syscall now returns the sent count instead of -EFAULT. The change covers
both the compat and native paths.

> net: sendmmsg should count messages before copyout
>
> Hello,
>
> __sys_sendmmsg() increments datagrams only after writing the successful
> message length back to userspace. If that put_user() faults, the datagram has
> already been sent but datagrams remains zero, so the syscall returns -EFAULT.

[ ... ]

> The unprivileged AF_UNIX datagram reproducer places msg_len on a PROT_NONE
> page. On the unmodified kernel, sendmmsg() returns -1/EFAULT while the peer
> receives the datagram. With the patch, it returns 1 and the peer still receives
> the datagram. Writable-output, invalid-input, and invalid-payload controls
> behave as expected. The patched-kernel harness labels the positive case
> NOT_OBSERVED and exits nonzero because its assertion expects the bug; the
> return value and peer receive are the fixed behavior.
>
> The Gist contains the reproducer, initramfs builder, kernel configuration, and
> baseline/patched console output. The staged initramfs was rebuilt and rerun
> after fixing its root-directory permissions; the unprivileged reproducer then
> completed with all controls passing.
>
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
>
> Gist: https://gist.github.com/shaos26/781b3e555e8339484c85860a8d2197ca

[ ... ]

> Thanks,
> Shawn Shao
>
> Fixes: 228e548e6020 ("net: Add sendmmsg socket system call")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
This isn't a bug, but the changelog reads more like a cover letter than a
commit message. Could it be trimmed before it lands in git history?

The parts that look like they belong below the "---" separator are:

  - the "Hello," greeting and the "Thanks, Shawn Shao" closing
  - the reproducer harness notes, including the NOT_OBSERVED labelling
    and the initramfs root-directory permissions rebuild
  - the environment block (HEAD commit, git tree, source version,
    architecture, compiler, QEMU)
  - the four Gist URLs

The netdev convention is to keep test logs, environment details and
greetings below the "---" line. The changelog itself would then be the
problem statement (msg_len writeback faulting after a datagram was
already sent, so sendmmsg() returns -EFAULT), the fix (count the message
before put_user()), and the Fixes: and Signed-off-by: tags.

The Fixes: tag looks right. 228e548e6020 already had the put_user(),
then the if (err) break, then the ++datagrams ordering.

[ ... ]

> diff --git a/net/socket.c b/net/socket.c
> --- a/net/socket.c
> +++ b/net/socket.c
> @@ -2853,6 +2853,7 @@ int __sys_sendmmsg(int fd, struct mmsghdr __user *mmsg, unsigned int vlen,
>  					     &msg_sys, flags, &used_address, MSG_EOR);
>  			if (err < 0)
>  				break;
> +			++datagrams;
>  			err = put_user(err, &compat_entry->msg_len);
>  			++compat_entry;
>  		} else {

[Severity: High]
Doesn't this make the -EFAULT from the msg_len writeback impossible to
return? With ++datagrams moved ahead of put_user(), datagrams is always
at least 1 by the time put_user() runs. When it faults, the loop hits
the if (err) break, and the post-loop datagrams != 0 check returns the
count. The return err path is never taken for a copyout fault.

That means the entry whose msg_len was never written is still reported
as completed. For vlen == 1, or when the last entry is the one that
faults, the return value is the same as a fully successful call.
Userspace has no way to tell that mmsg[ret - 1].msg_len holds a stale
value.

This matters most on SOCK_STREAM and SOCK_SEQPACKET sockets. There,
___sys_sendmsg() can do a partial send and the loop stops on
msg_data_left(&msg_sys). The caller depends on msg_len to know how many
bytes of that entry went out. With this change it would read whatever
value was already there instead.

It also changes what a retrying caller sees. A caller that gets a short
count and retries from mmsg[ret] will now skip the entry whose
writeback faulted. A persistently unwritable mmsghdr array then returns
1 on every call, and -EFAULT never surfaces.

do_recvmmsg() goes the other way here. It only increments datagrams
after its put_user() of msg_len succeeds, so every counted entry has a
valid msg_len.

I agree that returning -EFAULT after a datagram was already sent is not
ideal, but is silently dropping the fault the better trade? Would it be
better to keep the current ordering, which matches do_recvmmsg(), or is
there a way to report the fault without losing the sent count? Either
way, this is a user-visible change to sendmmsg(2) semantics, so the
changelog should spell out what userspace is expected to see.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207144312.4092480-1-shawnq1%40163.com
