Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262852;
	b=RD+4YKuDUPFGvGmw4dJ4bQpYRISv5CmD7O8uOd6iMjGQ/LGuDc9f/RPMytWx4Yxh7ARs
	 C6y81yKKTAdy9ksrSl36UBVxJEUSNlZNdeXc0cyv5XoGbZWjMbvLc74wo76UX1UxX7KTZ
	 9k9Bnk9sGqb18pvBvhoq35SkJyQtqD3wLWt84Wf2GS7BDsRgK03twsrzUOSwnc4XUYS1e
	 AFU5DturzcNaTJgG5uocr7WBL7vpyPDWNL5IDs0ikc8774vJgzQZnkzq9sA8D/I0i/ulV
	 cOwPVjWR+PKySHPHycqtxoZzlatrE2vHTXBqE8+4+QtbKVts6my6233FOiOimYnlKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dQc66Brwi8WM3SilaDE1QRO0mLDEhkOOUGyZiwwiLIk=;
	b=pxsftvnOZB2Dw/7lIN4yGG2OyQ2NduQ6Dp+0ao1oXIOVMHb+kA+BxL+yfYRtZZ5Y11SA
	 Xz1bk2lyX0XJB4yBVuUaAkAYfakS0ywU+bkzXO2ZpKGjT1HnTjJBT++mK4+3xkqxo9acl
	 Txsme/96kG9GFNLmSni+mBlHCkHWQNNK3LsgL5E6MOebggvKIQkNHuso4IbwEHfSV7OQw
	 PmnYrVOXbx9t1KxCfrdv8gwmnS7IAix+r402OogRkpFFb3L6DDDDVgA87LZS0+3haHwqt
	 GicFIC/LxwHdPWxBW2ixHePlvX9VM59GoH8NdVTWddaj6b3PQILA5KCmIlqWmz7KGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nebusec.ai;
	spf=pass smtp.mailfrom=nebusec.ai;
	dkim=pass header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=FG6kOyDu;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA48606A330
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 15:40:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBA48606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nebusec.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nebusec.ai header.i=@nebusec.ai header.a=rsa-sha256 header.s=google header.b=FG6kOyDu
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f05bc71e01so20320395ad.0
        for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=nebusec.ai; s=google; t=1797262851; x=1797867651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQc66Brwi8WM3SilaDE1QRO0mLDEhkOOUGyZiwwiLIk=;
        b=FG6kOyDuyvIZs7ZXl5TL66HL0snVwyodlW5ulW6qhqalWWtkoeOWtUQE9eth1+ihFn
         GAmMPCHqnExqg/jaL9cDya0pNtWj49yTMTTpkF5aW3ieX/647NqCa9MbTznt9ZDz1S9A
         YIyXxL0Hn6kiS8D171VQ0TmPTI2u1zS/aWP3t4+8OlBPPbv6K3WolN/FgAZ2Koe6RgqQ
         vUo8xMmx5jboK3UwppqrJcsf4+M4EQsG4Hc5uMYQ7TU6WpLDXgpT57Sn7QzH90Je7JyJ
         Azvj76Q6yDPy8Abhq2l5Epp8VXD1blzvKXJL1L+SEt2K0r02u6mMVxfAEaVips/TJsFQ
         wQ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262851; x=1797867651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQc66Brwi8WM3SilaDE1QRO0mLDEhkOOUGyZiwwiLIk=;
        b=tmcAbSZtd+WcfC7JjIlnanQbuJczhBr/Ho2Q+2mqhSMyv/b4rcpLvq4Iv+jBNC9rEX
         ts21SBnQVCwRoB/J3leBbziv2nD3Lo/1RtI26hy9d0dS+u7OzAr3PaiOJs7FgEL7WAHM
         mbUCx7zVOHGCeaf0WTXaLf4tUgweYFH8dA080/kVJ+eGDKCcfbvlPgS4EgFGAoRfHC7l
         pbFPPts9uLlPcbMUOZahWZY1bk/MYh16cZVciISrSGTjIBPX0bohYRVfy2S79cdtS6yY
         ALrtjiHCgkaL1EN8SVvgsQ2DjAEwtAxV4oLykfVRQPEdGPQMk9V3vLXF62aTzKm+ZftW
         zLMg==
X-Gm-Message-State: AB4q+uGwL/aIjyW284ZmbrEQ4TTSGb4q/7tktWKb8gJdbmKYHceA8/vT
	qNREr0NIDbAeN+g8IKbBfLEgobB+nyHyBADPcdBd9c16Qtm/74TQ31mDLnyohpaEy5XAK0mU1xE
	JHML56Ntu
X-Gm-Gg: AZFdTZc74Teso0CK+yR53nCNpNZEdukyNZeAxsAwUxTR++3UH4JARG8LX7gTxcMu0iL
	uDOv4EFH8aHerNDJ2KIBFvHWWVJnui6MMwRKCL+vUAvb7fmZk7NEBE4Pc7lA/FUx9b8xxFSxLW2
	MPktG3qC+ou+y55B3QD+QHswXzTQ/yE0MwUYk58TzOdVkD8GV1ISU63pklEX5VoB6koYKhkm7KZ
	ASHcz8BNx6L3Z7qkq5ZYRiYaBBih6r2E/w4TlNokfArEPKxjejbetRMcLJ7BA+6TMOR/4qxiYWU
	wuWeek/QGLLgTOpjv4iU/DY5LE0fWT6grfb8XsRn0dN76vwGVnunGI2oEGL9VOl+/pLvd2doox7
	JgtpIkowu6gJFR8gQ/ctN45JX6bowFdtiSOZ56F7kWKH9HGrOkH0RUeTh9zdzsVT1GHNMXKG0sw
	y7JPEBBOrLt/+oXgXIHU0W1w2SoYPmRJihnpCd/7kdD4blFelzPJIk075lrRVWXJgQXLIQVS61e
	nC909o9s9RFEnt2ptrRyT5JLbbQpJFdslrunW/QXbAnPQ116yluk9Jz+qoQU5ozvuwpE+Uz940q
	q3iXxIT0oeU1U0i6wK5VX4kpF/QAm75GSn2pSmUDldhWwSRjZ6Vu6Tdjka5wu/iTEItxaVP59Se
	E5R6Ap9UgYRHh3mJGf+74
X-Received: by 2002:a17:903:ac3:b0:2e9:5ed2:c394 with SMTP id d9443c01a7336-2f4a93fa8a0mr61072385ad.44.1797262851084;
        Mon, 14 Dec 2026 07:40:51 -0800 (PST)
Received: from 24c857d0c3be.. ([122.51.212.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b2d614ebsm49280425ad.5.2026.12.14.07.40.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:40:50 -0800 (PST)
From: Zihan Xi <zihanx@nebusec.ai>
To: netdev@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	kuniyu@google.com,
	rjethwani@purestorage.com,
	brauner@kernel.org,
	runyu.xiao@seu.edu.cn,
	leitao@debian.org,
	jiayuan.chen@shopee.com,
	zirajs7@gmail.com,
	tom@herbertland.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	vega@nebusec.ai,
	zihanx@nebusec.ai
Subject: [PATCH net-next v3 2/2] net: kcm: document transmit memory budget
Date: Mon, 14 Dec 2026 15:40:09 +0000
Message-ID: <83ffdfbca6430c6622045f78792339dd589e399b.1796951967.git.zihanx@nebusec.ai>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796951967.git.zihanx@nebusec.ai>
References: <cover.1796951967.git.zihanx@nebusec.ai>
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

Document the per-message SO_SNDBUF budget used while KCM builds and
queues a message.

Describe the memory charged to the budget, EMSGSIZE behavior, and how the
captured limit interacts with a later SO_SNDBUF reduction.

Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
---
 Documentation/networking/kcm.rst | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/Documentation/networking/kcm.rst b/Documentation/networking/kcm.rst
index 07778f29211c..208b7303ddb7 100644
--- a/Documentation/networking/kcm.rst
+++ b/Documentation/networking/kcm.rst
@@ -102,6 +102,21 @@ greater than this limit a corresponding error (EMSGSIZE) is posted on the TCP
 socket. The BPF program may also enforce a maximum messages size and report an
 error when it is exceeded.
 
+On transmit, each KCM message has a memory budget derived from the socket's
+SO_SNDBUF when construction starts. The budget accounts for payload bytes,
+skb metadata, and conservatively charged backing memory retained by page
+fragments. Consequently, the payload limit can be smaller than SO_SNDBUF;
+small SO_SNDBUF values can reject a small payload when the required backing
+allocation does not fit.
+Backing shared by separate messages may be charged to each message.
+
+Increasing SO_SNDBUF does not enlarge an already-started message. Lowering
+the live SO_SNDBUF can prevent further appends; an unfinished SOCK_DGRAM
+message can be discarded, while SOCK_SEQPACKET preserves its partial-message
+semantics. An impossible message budget can return EMSGSIZE. Temporary
+socket-wide write-space exhaustion follows the normal blocking or EAGAIN
+semantics, and SOCK_SEQPACKET can return a partial byte count after progress.
+
 A timeout may be set for assembling messages on a receive socket. The timeout
 value is taken from the receive timeout of the attached TCP socket (this is set
 by SO_RCVTIMEO). If the timer expires before assembly is complete an error
-- 
2.43.0

