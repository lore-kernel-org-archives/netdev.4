Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797609255;
	b=kqN7ETPdUs7Y6AoiFvCwwtJmRMNS+oC7vMJDPsGs+bHKD2hb35Jt8kL/f9AFlmJ17vHQ
	 a2L1Byrnq/hAdXOenhATO2cqR2nGZak9ouWqd8QWijYTJcUWzBnuRpfclq4iBZWa3TWtS
	 XjBA0ErDXlBj/sBHa8zXDlJzINllsqW/UGLSjXYPQyGLpsQpuJoQp5Qy3LZ7LSUm3NTM3
	 T8+atLspkgd6mOS8GyhuPznWGqwtOyJ/2L+tPOqdxhTqLvQ4EzZ+EC0+qXqKV2NdZplhU
	 6hRdFON+we9kZQ7hx655Pp6ayuifwy3B/f6YPBohXjLzzUFsDhcOHSnnQvHrLA+eJqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
	b=gc6x64QepreURHZs7oqIZKjLaLUqQhXLrWbFuDQfEq9SY051qjBrmcyNF2QlcFm0YFl3
	 4edqoZgHSfmUkTFnKYDr1z+QscPnQm9+RBYhz/ZnZU7A0Bih91HcvfYzm3yvhHRs11iHS
	 xjlTRLk7YIUzM7dbLuHwyaWNaesuHHp7TdeMZtDHCzHjqil338uPy+MTVqIv5Z7L4/BQM
	 SLfP4dUQ+VNFzm40QDTpJSMNvHhg+vZME8cTOg1e2mqXRqSAEKsm5wnvug6PKtlxbR2N4
	 qlfq0sYtTP6iN0WMnPY3r0CfUWyAhhP/vBEn+81hb21YeCicsP2dOH1Iq9HHlJy5Ywg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98536606A33A
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 15:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98536606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CwDn6LqH
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5605ae666fcso5861cf.1
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 07:54:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797609253; cv=none;
        d=google.com; s=arc-20260327;
        b=rp1b/1Z2+YR53ZtB05BW+KK9iNc3L+B00/YiSY5l9rWoMTXECCA7IZYw6fhv7GfF5N
         vWM1oPSoUiUpTa3M0M6RBe8B1aV1AtzskaALLe/gJJsPoySg1ze9nzXUtWUbCeFfrjVd
         45CRgy3MxjrNtkkNc9o5g1yJyCettuiC6hrvwGwwfQ6UOSqhyL6JIy+xS+JqprBtnNog
         PuCI6F7bAghwwUauznqqyWstGPOY+roiqECI4/kQ63vYHzT0GkNt1r+SxYdiDSszwgwb
         gRf0PGm1Sx8rCXURYldc6cJ6rOV7rNEvAIqsP1Mj4AN5xYY7NmXH6BeNjavz3XiINqth
         Rhxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        fh=Uk4hgMbltdbLffoS96JdjGF+C6C3Mqa47dKqRtyeDek=;
        b=K5SHE+rtMpodzzKTecVUa63fQfRjdAzkV5ZYlwZ8n/lFpMhhMaRmzxf7vbohtzGk8w
         OnQlmw9qvnUTz6kv5oQl2jI0xJ0v4KjrxzN36V6UPgrbcHLJlK0yfVUaEzwe0qUBYVxo
         PrR7VwBGHqi+D5tHA3RrnmCcN2e6gIn/p1FZ3p4pU2nVWIvRArfhfAAiXmAlH7m2HKwa
         NvYOUGp29V5N57ZZmmhAsuCn5HHAHFuDPU5KuV0Eo4euStbID2OI5RSS/eTJOJ2ykrLJ
         QKmkHM3G80TxGAeIfTTUHktPIdpWUkydP8Hgb7eHsYvhJ7wf1BNBhz0o8Y6i+LXWLosc
         lYOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797609253; x=1798214053; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=CwDn6LqHjQJGUvAbfOQOeVqQHtwjrReuSBKFqz63xr3qJ0n/EtLd0cKcVnL+jgpKve
         Jr0NyEP1oU1+nxftQN5YSpvjohB2eDks0fH8c/NCVjACQAuzYg4WTa4Qk4CKYCII/rAg
         5mejwPkKkHJpUMFko3FRszF/R6h2k98pHJRTzcy2VF8os73mnajF0qo4Hrh0s7t9q8cN
         Hli+pJIeA6lr85tWwe4WYipJe6KySIprKW8+oLyhsd96RKJBR9jnK3Bi/lvF3KgoUt+8
         /HjQXdnCreEkBeCtlPkcJ6yFi0yu+lJNfB9yso0Ppfik3OCt1IJoecfGg3mXONtA+/TX
         deBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609253; x=1798214053;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HzdG141pGIlCzVepJQHXBVjPuYXg7yVAVimwr7AdOXw=;
        b=pCRbFwnx+s3uXKFF7WsmyD0Nj1Tb1oCQiY4bWGnUmyQN8nIQWXz3f52vP5nljsE3mE
         dXVkrKNN2W1s03YAULje1aBg/udfH4ALdx0V3Pyba9OxMLFxIGwp3qPMWBcwF61r6Tts
         DEO7HqOwP2i9XI3bHZkdgj8Rd/UKV15s/ZiQsiZo6/YVli8TL7Dtt1mWxi/tTzyRLUeX
         fg5iI4a0YucQorqVK+vNnfyS2v7vR9bhV2M54BkRwriaslAw/CIJcVUwNY1w8qAX2N8/
         8zV+6i8KGA4X8WMuiBVbRV78/kmreX6utPwRSKbX7Oe03JFgssYVTQWC6iPkAZXAqWBW
         zbew==
X-Forwarded-Encrypted: i=1; AL+hErE4KyCLI7B5TzD5iQptwJ7xClYr7f8IbWM4tRwKPcDXJpm5xTR+J0n/yN9bWfqG8lU4WeNEIJI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb07DwVxtiOoMqAzFw3IBXgoWGcyCPHHP92MHrpD8e7igO7E2B
	01WlHRz4J/ngM6QHmTSi7/NSTMTBl8oZRdnLYLZs7dRnfqQ3qYzai7N6GuKek1ozZ/cslfYgKfT
	kJilxPHo49dyDDSQSvgnrhrNW7jRDlKdw5UY3PmAA
X-Gm-Gg: AZFdTZf3v4UhWilOkvjz4aShNs+ZJ0ESA69EDUUsdZL/jN4gl+uRivfRzoRGmbWbvA8
	1UDQZLwLzQGw1BZHi4b4WmJx0W63xt9kh8VNDKO1DJiyYD9CK4fOJP4Qaw4ccC1FO3zbBthj/4w
	Ntn8Puz1pPdDUOPjMmEVM0k7YXf5F6cJjMhScFtAB9Rb0nUE5OSNhuZNvUrS3l/VWlgvBdaHpAI
	DR6hmI8qXqK6UUODZ8Icf8z243++MaeNoyZLGpQC/zYe+h2e02edMhqmL0JeD9yQDPz67upVUgt
	u9hHr2L8EYNmftza0u3rgXE+wBT4CGT/dH78oLcVzvmgNzx48pdlnUb9MZablHmkSKrVzhz4cno
	e60IFV3hR2kj2mlQeFaCNKD5bNxz7YRsXOa5m2eXm0aJ1SrBjAogpGYXCizSM5dlA3WlOA1GkEd
	1o/JRmCo7quOnQ70TwoyylEwjFsCHrMBpZOvTfLHdjxz62ZSxO
X-Received: by 2002:ac8:6112:0:b0:560:27eb:fc37 with SMTP id
 d75a77b69052e-5605c34f368mr8624681cf.19.1797609252769; Fri, 18 Dec 2026
 07:54:12 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214062028.1840087-1-xuanqiang.luo@linux.dev> <ayU0PZXA9siWI-gE@google.com>
In-Reply-To: <ayU0PZXA9siWI-gE@google.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Fri, 18 Dec 2026 10:53:55 -0500
X-Gm-Features: Aa3M54od4vREltGFHSwmmQF2wUt1RsmQ5ulfnRQQ_Tzn_xw4tZxMJ-vDa8-gzKw
Message-ID: <CADVnQymt4qjpt+UN=aFLXwb1HHfhZkLDisFQcSkGU1XituxX_A@mail.gmail.com>
Subject: Re: [PATCH net v2 1/2] tcp: do not queue post-FIN segments in tcp_rcv_state_process()
To: Kuniyuki Iwashima <kuniyu@google.com>
Cc: Xuanqiang Luo <xuanqiang.luo@linux.dev>, netdev@vger.kernel.org, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, Eric Dumazet <edumazet@kernel.org>, 
	"David S . Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>, Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 8:25=E2=80=AFAM Kuniyuki Iwashima <kuniyu@google.co=
m> wrote:
>
> On Mon, 14 Dec 2026 15:20:27 +0900, Xuanqiang Luo wrote:
> > From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> >
> > In TCP_CLOSE_WAIT, TCP_CLOSING, and TCP_LAST_ACK, a FIN has already bee=
n
> > received in order, so RCV_SHUTDOWN is set and tp->rcv_nxt has advanced
> > past it.
> >
> > tcp_rcv_state_process() currently only ignores segments with
> > !before(seq, tp->rcv_nxt) in these states and falls through to the
> > TCP_FIN_WAIT1/TCP_FIN_WAIT2 check:
> >
> >   after(end_seq - th->fin, tp->rcv_nxt)
> >
> > An overlapping segment with seq < tp->rcv_nxt whose payload ends at
> > tp->rcv_nxt and carries FIN (e.g. seq =3D=3D tp->rcv_nxt - 1, 1 byte of
> > payload and FIN, so end_seq =3D=3D tp->rcv_nxt + 1) bypasses both check=
s.
> > tcp_data_queue() then treats it as a partial overlap, queues it after
> > the FIN on sk->sk_receive_queue, and advances tp->rcv_nxt.
> >
> > Repeated segments keep queueing post-FIN skbs, leaving SIOCINQ/tcp_inq(=
)
> > non-zero after EOF and causing __tcp_close() to see unread data and sen=
d
> > an RST (LINUX_MIB_TCPABORTONCLOSE).
> >
> > Per RFC 9293 section 3.10.7.4, also ignore segments with
> > after(end_seq, tp->rcv_nxt) in these states. Pure retransmissions
> > (seq < tp->rcv_nxt and end_seq <=3D tp->rcv_nxt, such as retransmitted
> > FINs) continue to fall through to TCP_FIN_WAIT1/TCP_FIN_WAIT2, where
> > after(end_seq - th->fin, tp->rcv_nxt) is always false (given the
> > tcp_sequence() bounds), and reach tcp_data_queue() to trigger D-SACK an=
d
> > an immediate ACK.
> >
> > Note that overlapping segments carrying new payload past tp->rcv_nxt in
> > these three states previously fell through to the TCP_FIN_WAIT1/2 reset
> > path (LINUX_MIB_TCPABORTONDATA + RST), and are now ignored just like
> > seq >=3D tp->rcv_nxt segments.
> >
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://lore.kernel.org/all/sashiko-outbox-233462@kernel.org/
> > Closes: https://sashiko.dev/#/bug/linux-ddef83cf-eb5a-48d6-b4ef-687a557=
a5260
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
>
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>

Reviewed-by: Neal Cardwell <ncardwell@google.com>

Also looks good to the LLM I asked to review.

Thanks!
neal
