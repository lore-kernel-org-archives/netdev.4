Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295650;
	b=fI54gPpQwkvaGqKMB5TKeSsqK2Jg2L+aTtso20PekLSWGGVnOfBs1OsQNtlAkq6pliwD
	 FJTpxyHRSJvJYTeddr4pFFAe5CLjae9VmVzEZYH4bQiaybUsGVbpPKtsM8LDfQH6JOpX8
	 npbTrqlFedlcJe7GAcpJTu0Tx6Y6bafaTyUpxBIBfJ98K6ejwLdShmgxY1M2thL37xMTn
	 pNnWM80WgDIRv4k0wa109GLtJiCPLaT1zG4wOXhASYf6TAp3d8K+Cdq1i3V75SluYJK6K
	 XJ9Az6P7cVBlvHwNJHTAA4I/tbl8LqmRk7yYuU0qALUOUlE0OBozRpFu7jrr4/Ts3eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
	b=iFkcgIvQXLsbdmlkKqPgljzIbBNEgqPYRJFYzsEXO41wZgZTbG9qipxJAYhBKsBR1rCZ
	 sdAjORPni60UI4A7E5DDZx8nE6D4em8IJUJ9YI9Dm91SYiSjtErJ0L3lAXHxSW/EjQPxz
	 RDjmM7DxTH6k9dguj79KMK6hJFv1mI8PFZ0F4fiJGe1HWm94xAzmjaFh3xyWk9uj6sslP
	 bRcbBgQVrbclC6KULib+hZLqDBW9RhWivqcuOXTdTJ0HFSSZFKsu4HPLPx4DXKN4PFZtl
	 NBi3xLSQvGvIgUbNNDxhzyqgmZ7ZVmlVeokFEuU74QjXm4UEyvRZBwVlu7LPmwfOSOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs9f0yC;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157BF606A320
	for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 14:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 157BF606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hqs9f0yC
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso40331835e9.1
        for <netdev@vger.kernel.org>; Sat, 26 Dec 2026 06:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798295648; x=1798900448; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
        b=Hqs9f0yCyh1EZUInv9rtEcdWytFWiVmxdwIHGjVnmIN4qtFZB7Iz8J7oZkhh/818Q1
         OjT4mRXfw6k8tMsvHwhunBS9Id1F8NkU6dUbg+AqIrIr7U7T0DmxUtDtl1fHsOoSNr5w
         RMc5ztEutILNfY02Ay7lQj1JAOvzLBCHbH9hD8CLbK+7bJxGc0VcHqLnudVfTEXYQOkJ
         pKNgvqRsdS7VorEiEPAkoU1twCT1HSa4ErkDj81am0AJ3yh+WXkKi8SzSpOu0358jKpu
         s5xadyhhZpU56MAfwMSyNwP2oT5EDLg9o/F3qPR3qmukd8bb7KsubfW+Y/Xhtvyk+bpx
         wQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295648; x=1798900448;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvzMhuOSl6ehvlxQEGA8tzQo7cmhWNYLRwmeDS6+6ZM=;
        b=y6VcEamqb796bn12ISRrJIP2TrZ5p+aKa1jA+pC264e4RbJ6fOr1qzACuD9ysGo1KW
         ndDFbZ72a/Vb1oufU00Nl0YkJvIrxdRhsxG8KwiKjINgjwqXAQ3WZu3SF94Kd3wmRDpc
         Hd+Q0hgJx7taBwxKCwxytS8R43rgyif6RRI5DcSr2DDUAWcy51x6AWtb0g9SQs4xwhKS
         LQQ6jiPcUrMLLnIcghEIRhP+lLAR6wvw58pwGJWJ7NEaXyluYhu03HI5rO824/2XKD1z
         LXPvOT3rNS+TCPrac68vK8EbjNpYQpTecLIXNFx0yUz3aGY9F+c6A48zMuOdwYz6Uw2T
         m79A==
X-Forwarded-Encrypted: i=1; AL+hErHbT++hZAxoT/Ks8zmVKs41oLSB+YHJyyKjFeMe82tXmopapDcRYkRj+MhkN1A5Z8/qxb6qJ/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4M/dC1HQC0tK6f4nIqRT01044cZkuVPnbY+ng7KVzHLo6KCac
	gBc1u41/sXq+WL77dXQCeSov56eSfImeNbJtVWE3PpeDUz7xvylFkta/RFHcQNeh
X-Gm-Gg: AZFdTZdXRHxuLNV5opo5YpYRHVgEDVIZxvVVdS5gZKrCXnU01aLul/cNS7pAtWwb9JX
	UXqroV7wlWEeLAhBMo50zI56aFMZn/X9heuQa48F+OfZWo2bH/MFo31gH6k2VATWQbSCyA7fqqL
	dewF9vgxS2z68MFll6boJcPmZr8OkE1KaLdAaJTaZFK7b/K7x6W1Lp3TspJZN4qX6NPwuXJ4sak
	shBReBLUzFFoNr2CVFNQyncJF2X0NpRjCBz0Y+6MMFtO7qA+D4Wj/Iat1GpFchxyBJ8ARuXsLIJ
	lk3/SHaTd/75+QF2Z7jqncCQKmw223FmOBQ34zz29mTtFREQ8gz8hFlkP94kuZ/tp5Fj+Yj4qCJ
	iljtiVC9dWoFqvKeNc116QlceloD2a2qbCi3x3MYyc1kpCg2PBJbYih49z8W9vPBTdTeYXMS/06
	Q/K3VZK1F8IyShz7Y2aLKhjkWGbCs3kcSkN7/p8Gmi/y0bMqtF30dS51bT7ZxTIX+74yy6tnrQ6
	5uNxcsfRRKws2wPbaO9dkpvlIcP1cf5P7N5nuO4cdjwohDNCv7dFzKydDWyJEZ6prfQ1E8idvCJ
	wfVN2MXbMdROIQ5+qH5WXJBn+TsZRq9keHtXQz8gI2/0Nu+ghDSQ5RkidWaFZEZ88MC8G3m4sJM
	wT88iFICwQAEGcdhvrNyQZ8usrZCMMem3TUDT
X-Received: by 2002:a05:600c:4ecd:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdcf8b9332mr254009605e9.8.1798295648313;
        Sat, 26 Dec 2026 06:34:08 -0800 (PST)
Received: from al ([2a00:23ee:16c0:366f:c8eb:bfe5:8c68:930c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm49135186f8f.17.2026.12.26.06.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:34:07 -0800 (PST)
From: Aaron Lloyd <aaron.ilift@gmail.com>
To: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Sitnicki <jakub@cloudflare.com>,
	John Fastabend <john.fastabend@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>
Cc: Jordan Rife <jordan@jrife.io>,
	Yonghong Song <yonghong.song@linux.dev>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	"David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Aaron Lloyd <aaron@iterationlab.io>
Subject: [PATCH bpf 0/2] bpf, sockmap: Don't repeat elements in the sockhash iterator
Date: Sat, 26 Dec 2026 14:33:39 +0000
Message-ID: <20261226143342.277184-1-aaron.ilift@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Aaron Lloyd <aaron@iterationlab.io>

The sockhash iterator starts a bucket again when a read() ends inside that
bucket. User space gets some elements twice, or never reaches the end.

Patch 1 makes the iterator resume from the next key. Patch 2 adds a test.

Jordan Rife described the bug in an RFC that reworks the iterator to hold
the socket lock [1]. This series only fixes how the iterator resumes, so
that the fix can be backported.

[1] https://lore.kernel.org/bpf/20250909170011.239356-3-jordan@jrife.io/

Aaron Lloyd (2):
  bpf, sockmap: Fix sockhash iterator resuming inside a bucket
  selftests/bpf: Test resuming the sockhash iterator inside a bucket

 net/core/sock_map.c                           | 22 +++++-
 .../selftests/bpf/prog_tests/sockmap_basic.c  | 70 +++++++++++++++++++
 .../selftests/bpf/progs/bpf_iter_sockmap.c    | 10 +++
 3 files changed, 100 insertions(+), 2 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.53.0

