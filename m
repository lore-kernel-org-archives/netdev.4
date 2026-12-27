Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408786;
	b=4ceePrICnhuSYT/hJJWZAoC9pqhlAW7Kf3Tj/8h0bdVDE7DT52wsKsbjHRZuhZ4+PFva
	 j+TSU7UwWPChwrhcT9NlbYCDcNUOn1jyPXZT34LEwmn5eTFm+mQsK7nf6NWKj3QewaNNa
	 u3bcNNmsfjSqoolC+D0oTepBqLS8iJELUD6oS7jISNE2WH7D9LTdWp3pyyjfkQQ3834cF
	 essBSzmf+Pc/jneiJl1z5HmuioyM6rHLWKct53G/LDAcVm3Ryh8d3wpujoUp8nZqL/KyM
	 7x9W7peO993qPuScus7WR6bFyHiXOBbGPV+eNNGvCfm4jJaK1FxTRnTUcu57LGDtGLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408786;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=26DKvyFjWVK7fCssGu7xGdVWoIn6EC/rWDolANWujIE=;
	b=Sht9757R5jPaiLTZO7e4UOZuG3RNtFfyHLRtBSJA8CSAyB6Bpuqn2X/9ycKS1dHYurRT
	 KwIjjEceKjtMaG6K05/FO3HtFnK8b5wwTqhYvTN/z5CWxuyY9/AzsJVLXsaSakucZ+IYY
	 bu1jJGsDFVkHKCAv7zW5lYsClbQKLwCS9jkI5QbJ8z3qTSMBMvI2B2H1eLHHD3WnEWH1x
	 T0rchOT8o84Eam+Hmo/t7P+OD8GtWRjbVUopGonFL+q4V3a+bKWKoyeWtbqBFQsGYnBVV
	 piJfmW7yFn2b0npZhhz1kV5WM672jvR14ECfGEWfEFJ5qRbEGJdyoeBrBRAMNkq8/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di+ort4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6D9606A331
	for <netdev@vger.kernel.org>; Sun, 27 Dec 2026 21:59:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=di+ort4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C28C21F000E4;
	Sun, 27 Dec 2026 21:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798408786;
	bh=26DKvyFjWVK7fCssGu7xGdVWoIn6EC/rWDolANWujIE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=di+ort4QCJF0QLE89Ld0HWbFSIU+quYUlg73xsdUyEpwuIJKOp9udldmdW8z0+WTo
	 7dZt1FyDSiyt7x9hxVN0dl/kIYvlXRh//yFH3VKbORdT3gDqz7ANh9x9+swggxBQ+1
	 8uh7+iG9B5sJz+Oasm3KxetfZNERazq3rqEz/3ccuYWhZFWKKmwwP21djqLZ/9ruA0
	 roTMjXsTrcUUJ5xSMzBtMMOx8EF69jn6YVaSJlKucJ/jBXunY0iaNTCu7/vhpT6V7C
	 nGP5f/y1E10XdnC3trveioiTMQrp936Zgi+fNmI7rhOrzgEKrwv/DdNS3n8KbswHvw
	 ssRLfDTHkiu/A==
Subject: Re: [PATCH 1/2] af_unix: rewind msg_iter when a datagram send fails
From: netdev-bot+sashiko@kernel.org
To: axboe@kernel.dk
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, kuniyu@google.com
Date: Sun, 27 Dec 2026 21:59:45 +0000
Message-ID: <179840878528.179043.6036078331879852055@kernel.org>
In-Reply-To: <20261222213917.288217-2-axboe@kernel.dk>
References: <20261222213917.288217-2-axboe@kernel.dk>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit "af_unix: rewind msg_iter when a datagram send fails"
  fixes user-visible silent data loss but has no Fixes: tag and no Cc:…

--

af_unix: rewind msg_iter when a datagram send fails

unix_dgram_sendmsg() copies the payload into the skb before it looks up
the receiver and checks the receive queue. On a nonblocking send it can
then return -EAGAIN with msg->msg_iter already consumed. This patch
rewinds the iterator on the error exits taken after the copy, so a
caller such as io_uring can retry with the same msghdr.

Link: https://github.com/axboe/liburing/issues/1707

> Link: https://github.com/axboe/liburing/issues/1707
> Signed-off-by: Jens Axboe <axboe@kernel.dk>

[Severity: Low]
Should this have a Cc: stable tag?

The commit message describes silent data loss that an unprivileged user
can hit. An IORING_OP_SEND or IORING_OP_SENDMSG to an AF_UNIX SOCK_DGRAM
socket whose receiver queue is full gets -EAGAIN from unix_dgram_sendmsg()
after skb_copy_datagram_from_iter() has used up the iterator.

io_send() in io_uring/net.c then returns for a poll retry without
restoring kmsg->msg.msg_iter:

	if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
		return -EAGAIN;

io_sendmsg() does the same.

On the retry msg_data_left() is 0. unix_dgram_sendmsg() does not reject
a zero length, so it queues an empty datagram and the request completes
with 0.

There is no Fixes: or Cc: stable tag, so stable maintainers get no hint
that this should be backported.

A Fixes: target is hard to pick, because both the copy-then-check order
in af_unix and the msghdr reuse in io_uring are old. Would Cc: stable on
its own be enough here?

The later patch in this series, "netlink: rewind msg_iter when a send
fails", has neither tag either.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222213917.288217-1-axboe%40kernel.dk
