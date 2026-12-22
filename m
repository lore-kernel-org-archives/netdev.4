Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975562;
	b=d7VUj9bPkSyEh6cntK97TDY+sBHjvHJAOkQVO/W+7AJeWWwp0icfBZ6T9uCParM2H9E8
	 d92Ux98LOOwjy+E8xCl3iiWaKwwVdXr87PzjmxcGDdCvtgmI0u/9VUYxcC9erCQszrrLU
	 sRNcXdAOZpUfw1skWJACexFvP5NtcgDiSdV6lImVMDf7h0WboZ0gloaiFAE0pFahu9+Iz
	 PihTByiWHmyppJmSdV8iy12OwCAXNBiLMdJDL6LSrR70J/jUwCiySrl+dEYECYtkswx9q
	 Ss14cRc6E6UEKs4vfjGf96GGBI1J+Ft/NH2jO+yWLccnbNx4KNb5OwE5ZihAHPAQQ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9+qMW+J2/iBZz6vXemIoiY5WLue/6qYw/AcKv+mUiyk=;
	b=3Kwz+enU6E+uHIFebBTbp6gd6MNh7GzHRA0elVjEJ++h8GlLW7OlO2f7TCikhkFhvU+1
	 93OlnfOxruIEh5wIC77OKp4TcVERBNXsw8dE3rrS0crd6vkQjEBQWfhAs9zAl3NFZb/ox
	 6iq2zWlH4TwivuUpJdouUvlJbZJXIf+reHdv9VcDa6OGhwZ2NAPymBncwcbf1vybalA6M
	 egUBJTDlvKEOGdtnwQ354uAP0i+CmAO0rAjuh2ToScGzZtcpVYYhCINyPe2IDDH8Htlk8
	 biKgRLW8bscRgr7YDn87GBa9jiwrk+oc103DaAkAKb2Q5blwqvbNkYydRbZMQgz1/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGH+AggE;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9DB606A336
	for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 21:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F9DB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JGH+AggE
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so979811c88.0
        for <netdev@vger.kernel.org>; Tue, 22 Dec 2026 13:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797975561; x=1798580361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9+qMW+J2/iBZz6vXemIoiY5WLue/6qYw/AcKv+mUiyk=;
        b=JGH+AggEjF/l7tHpfSFROCPsPABAPS4FZW9TB4fP04TSGP8HTN6nNToeagpj7IaoRt
         cIcAQtxFGNzc2IzTHlxsj8Of864kJJunFa/i0vZrbvunwM/U46iymid1c+8/1RIbqNO0
         BvfsNZSgoDGju6FsiVhaM7ohPp9uEmdIRgUL/vK6yRNglt3ukQ8LLimQ4R0ZFmzJIvGi
         zY0USNpegtIOKhAajqhnO/6vmQdFd0JOCaHM0YmqVaLU7qiRqlbeQm77V6z78Fk/eOUG
         pwffXLQqze+L96nORMUEf2GvLPD60kZHwua3UTLZYAKE3/vCsnns6VO5cPu7BKqy4kTc
         o0kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797975561; x=1798580361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9+qMW+J2/iBZz6vXemIoiY5WLue/6qYw/AcKv+mUiyk=;
        b=NgSwVV2TXaYuLUQk3eKPC7ZOqPRYlCwgMGJkNC3aVVnNfW3+xxIL+G+HgDBFmiiBZ6
         R++55gOusbKlS57uHU2Gdhd75vIHMVwfinKBowHBZnnNnBRt20bQo6cU6jA4mBta0Y2L
         GJtyDRcDKsBNkAqpY8YD3VsZigYmf+UWqlLWOdihRu36JpmmyFb0UenwjIuBqdcKBe6U
         ZUSJ3KpPbZ305eQUxrKnt8DQk08GSAC5NnsfTbOLQELhXAdpyb6qivnx7wxYaw+3WT0q
         /8PP9H/SCgopp26loXii8faZUgTna4Pp1KT/NYcvPIq1i+B1Zr/olrH/4ppdqrIcagPo
         jqXQ==
X-Gm-Message-State: AB4q+uGQO04ugK62nmRVQqDxtMCfZtp5rOIRUlNHvzoXKkk0NYTRy45R
	Z3AoLEAnDoBCAl2cHAXdtFGrI9RsGZOBYrVZ5IAallHLpoTHWySQzjAwW44MWuVj0c0gsagCMf+
	kwx9sPlA=
X-Gm-Gg: AZFdTZdKh+jV4VzQyg77SJhEz7ij2D7cJaNKAwUimebML6ygFK76q81msi1S9zGiIHB
	ON+zn8ojHkgTpOW7qCS7VGYIyXFVmyiZylsaej8rGD/yo++6bVAIM3EiYy0Zf5Kv0mAkZE8omXe
	4pdUmretuDitVW+6rY+V0RrL48sTY0r5XNcxQGRB9sD0moB7owfWupMEKM74o09hlgEP9h3lNxM
	3helRdUU1ncYt9zesL9vmPkODJh3BW7W3NgZG1eJgzd29kQK1k2iuYQcCbNthym0kJSer5TGHWa
	kIVehrpaPdfNcljfQ/Yg7k3JgEO/LVPzmbQfdqrCFibQBbItqajU4YgE3JOjLUBf3eQRa5yaKH+
	L4KWvV89XgmtdYfMgWGHcMn2ug+9YyCFwDWrWsbsLP+wXDPMjHTrwteqfD9GEOwDi1TzZ59JNK4
	R3wELb/wu2bhqZyWWB8NQ6YIiqGYRCOUfGU6QTNQJtCDcI5oqfkQ1c6w3zMPvfuHgqpOUlIRURK
	oeR5Fhiw4dwDP+gtoCKxDo6CcTVCk8mGOcwvObIVKOzUnvrt3ibrjht0v/i8c2Ic9sc+4kseyf9
	8QDstUsgP0epS2tTh2yMBiS4kwYqGUkrLMXDI58ioCfXTbmVUGyQW9JXiaF64ZwNsqLexNfewZO
	QDT4ae5n8cwTO5ZcUFlCXFDjb47VlZAmX1/sCv97vsog6ofgZGzYxCV+r6CgtzVQRUR5MurTPQt
	ocGLOUh9TYwpCBlY5OV+U=
X-Received: by 2002:a05:701a:814c:20b0:1b7:89dd:56da with SMTP id a92af1059eb24-1c9b8b32aafmr3013489c88.24.1797975560737;
        Tue, 22 Dec 2026 13:39:20 -0800 (PST)
Received: from m5pro.uguest.utah.edu ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm35718921c88.1.2026.12.22.13.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:39:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	kuniyu@google.com,
	Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 1/2] af_unix: rewind msg_iter when a datagram send fails
Date: Tue, 22 Dec 2026 14:38:15 -0700
Message-ID: <20261222213917.288217-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261222213917.288217-1-axboe@kernel.dk>
References: <20261222213917.288217-1-axboe@kernel.dk>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

unix_dgram_sendmsg() copies the data into the skb first, and only then
looks up the receiver and checks whether its receive queue has room.
If it doesn't and the send is nonblocking, -EAGAIN is returned with
msg->msg_iter fully consumed. Most other protocols fail with -EAGAIN
before they touch the iterator.

A caller that keeps the msghdr around for a retry then sends nothing.
io_uring does that: a SEND or SENDMSG that gets -EAGAIN is retried
from poll with the same msghdr once the socket is writable. On a
SOCK_DGRAM socket whose receiver is full, the retry queues an empty
datagram and the request completes with 0. The data is lost and
nothing tells the application.

Rewind the iterator on the error exits taken after the copy, so that
a failed send leaves it as it was passed in. This is what
skb_copy_datagram_from_iter_full() does for a failed copy, and what
vsock and sctp do on their own error paths. The exit taken when the
receiver's socket filter drops the skb returns len, the datagram
counts as sent, and is left alone.

SOCK_SEQPACKET goes through here too, but its two ends are always each
other's peer, so it never gets to the queue full check. It gets the
rewind for the other errors.

Link: https://github.com/axboe/liburing/issues/1707
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 net/unix/af_unix.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
index 53a5553bfb66..00f4ab63fb5a 100644
--- a/net/unix/af_unix.c
+++ b/net/unix/af_unix.c
@@ -2174,13 +2174,13 @@ static int unix_dgram_sendmsg(struct socket *sock, struct msghdr *msg,
 					msg->msg_namelen, sk->sk_type, 0);
 		if (IS_ERR(other)) {
 			err = PTR_ERR(other);
-			goto out_free;
+			goto out_revert;
 		}
 	} else {
 		other = unix_peer_get(sk);
 		if (!other) {
 			err = -ENOTCONN;
-			goto out_free;
+			goto out_revert;
 		}
 	}
 
@@ -2316,6 +2316,10 @@ static int unix_dgram_sendmsg(struct socket *sock, struct msghdr *msg,
 	unix_state_unlock(other);
 out_sock_put:
 	sock_put(other);
+out_revert:
+	/* Nothing was sent, don't leave the iterator consumed for a retry */
+	if (err < 0)
+		iov_iter_revert(&msg->msg_iter, len);
 out_free:
 	consume_skb(skb);
 out:
-- 
2.55.0

