Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843829;
	b=JxLk6yW81sBY4nzHQeSkg7UEKD30xHwrZp3dwQF0x4p18GqeJUTS9f8TLtIjI9cOU3af
	 19XX03vpHYE8kAUCGPvTp4qpv9RMvjQKL+pPyDf2RKqASLbxXo9rgHe/FBQ82Ghf4JGKs
	 jDeEmRC4BMHA7oLV5vyjvjzdl1JbpU+bPpIm1WbJZTSo7PmDW4RpljnGI+uUGpmMPKVV5
	 55W/Z8X9wWMIxj9WHhNXPATkVDs6iOGSrVCQafbLLPgwoN/479ovD21ZnycZc3JD/o6iM
	 HOoLbLUZDseTP9NBxR1XorbLkOrAnzm+SEg/gYW8VkVqT3y92dDXAeBUjq6hivjWg3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZNrML34KuCLPBuVNAspjZuWW+GepD2nwxBnwJ7/3K1g=;
	b=v/Fg1Pm0Em0iJw7LpLOnUp41K2y9OEVGxonBMvBG50fJYOxbS64gk3A9tcrbK2gneWfm
	 rlbq0OoIhbpAab275S3c6B8Md7ozWY2LVb5cfogAT+kF6EK7ynGyBi7xUY70TlOEYKRLj
	 zzeR6MUttadkSsNEB++VqIMb3d3OBx21exJBY/1oI3dtTECmss5KfQc/samvh14FjbClI
	 K7L3YzkYv65+II8N9AWvqCajbh4pnDG2/tPE1TGfE5UdgBzGNfti+UP6kmM/wE0l3ny0J
	 1XQte9sEhDHAPQkH7ZGFTZWilUEHeNOCh4TeD2eSOq8ErHLg7y+xSq5hbwVA3vg4jQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=lance0.com;
	spf=none smtp.mailfrom=lance0.com;
	dkim=pass header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O6tjpFt4;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CAA0606A683
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 22:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CAA0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=lance0.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=lance0.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lance0-com.20260707.gappssmtp.com header.i=@lance0-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=O6tjpFt4
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so1228537685a.1
        for <netdev@vger.kernel.org>; Fri, 01 Jan 2027 14:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lance0-com.20260707.gappssmtp.com; s=20260707; t=1798843827; x=1799448627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZNrML34KuCLPBuVNAspjZuWW+GepD2nwxBnwJ7/3K1g=;
        b=O6tjpFt4L8rHRgt20DUhtAMFaYa0Em0Bp20rJqBreTY9XKwduyoHgHBxvCVIxdH8so
         cK4UtdCa1po5a/yEGZNu26JU9ypEMe8TKC4cTWHIxlsOI6o2zIMQuCh/kzPanzo2sgIO
         LEJo7ZTJdUK4B9WQV3p2RcKQ249CkGiQyR+e60/vbwfmRZh0OAyQHp8XwsdvM9KvXuxW
         FZbA6GsEvLKFvEbrcKGyqWzaUOU/u33wZX/N7tQ7V22wxSRDcttgiguG0B+sgFEy1Dlz
         7ZOLkyt1oklM92d8tpg1qdsieo3S8ziDWJksfk7s+Jp00iQv9iRvrJL7bM4S1SUk0hs1
         isqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843827; x=1799448627;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZNrML34KuCLPBuVNAspjZuWW+GepD2nwxBnwJ7/3K1g=;
        b=Jv1r2XADBo7vOQQIBeGk4ImKPAqMYBSLwQbr7No6mr1iAq1qgh4exr0hcjuOrjDafQ
         PpNJVDD/NbOLImrbj+2vjevT+znF/E9RlkWwtixTqC6vC8/8EUsFZlLsthPgl7DQ8Tvc
         bXXMG7OuV7TvTbFj+XoeIlJWy8IxGkHuVU+ZfJ57jFDRnu0zNF+gj7WRn4SSllmbZpWW
         ACvFgExOu+BMsUdqDxO5Nb76Ra00IgK1ftVICg+3VcA3LfSTaevQcMFsSJz+OUanqDbM
         yUc2V7JwzieJL97T/4FBI92DI9036G9nhbqxXzT1G6CcnJNs3qvSlBXkdZmVdPpja7kj
         8WJQ==
X-Gm-Message-State: AB4q+uGqoFQ/9zGs20+0203//Z1XSF/yk3qJZXYRal+Zi5qRgNSoBJg8
	PKxB+jFxitY39cxeaTLfEFZHx813C+BA7XX0jAxQLYiexb0Pd08TGmke5QR56LxY2a3Fr5bOEss
	yT1LBkNyM
X-Gm-Gg: AZFdTZdDKHJ50e3BOFGh7uwNfe86Q/f8TfSAlygzofD1TyD9/2lZmhfvNhuSqO8miCp
	mDOLMI+qIWwHLcJ3LcNV5YsaMpTbCw7Q8bmg9aJceHWxnEwdzIZPLpDbJhloApQ0FupBhWT+qRp
	saJRN9grvJ2xkpEi8hA9lzr9FOKvO4bs+chzE4RYstQICGGDpM8HBiwnBmisFNBv6PEEvbIXfr2
	iEK/Cg2m82uhpme8x4MdTnr2YMV09NJAIPb5r8Qmll2DLOuxALEBMRbS3GSljw7sNSDcdkaUjlF
	vlXryJ0nLBEFgk/RHsrXadqT9CQEZazUh78HGymWpqBFdVyohXVtzLQ7kPGbl00jnvc0pmBiqi0
	JXM9HXuYyJm02+Ven03ULLiyotejfem95W8HK8cvSkNwb5YcelxuAiNn14px0MmyMZRwR97N5rS
	2gFyFuSg4vpn39ajOdOy1D5XpfBKIU11qsMWBQJRZv7ubqbU5h9vlozqwH6X+KmU1+uOZxb9d0j
	5NDyQ2l4LAArYKppSOFxYh7I3sqP1jVyXzU3uEgsNrxTkVd/B5sZJl9ykrNGuHgIFS4WKSEHwMQ
	N1Ma0wb/Os9SEq5rBj0kvHLmtmSKTiVjesvzIfajhBm0gUOdPvVelcc0goEgsWkktE2FFj+SYZ8
	02uP2yyWk+cOEFF/9
X-Received: by 2002:a05:620a:3727:b0:964:6068:a7af with SMTP id af79cd13be357-9646068a83amr3320367885a.29.1798843827400;
        Fri, 01 Jan 2027 14:50:27 -0800 (PST)
Received: from lancebox.tail9a75c6.ts.net ([2600:4040:2078:2800:3cb4:7811:fe6a:a57b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953725c0feasm2953835185a.38.2027.01.01.14.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:50:27 -0800 (PST)
From: Lance Tuller <lance@lance0.com>
To: netdev@vger.kernel.org
Cc: linux-kselftest@vger.kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	mason@kernel.org,
	Lance Tuller <lance@lance0.com>
Subject: [PATCH net 0/2] ipv6: report route dumps that restarted
Date: Fri,  1 Jan 2027 17:50:10 -0500
Message-ID: <20270101225012.699827-1-lance@lance0.com>
X-Mailer: git-send-email 2.43.0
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

An IPv6 route dump that restarts after a table change skips by count.
It can leave out routes that never changed, with error 0 and without
NLM_F_DUMP_INTR. Patch 1 sets the flag, patch 2 adds a test.

This reports the problem, it does not repair the dump. While routes
change all the time, every dump of a large table is marked: 200 of 200
in a VM, where 111 missed routes and 186 had duplicates. iproute2 then
prints a warning and exits with 0. FRR and BIRD ignore the flag on
NLMSG_DONE. libnl's nl_cache_refill() retries without a limit, as it
already does for links and addresses.

Resuming after the last prefix sent, as IPv4 does by key, would avoid
the loss and the flag, but is a larger change. Would you prefer that
for net-next?

Patch 1 touches the same lines as David's
https://lore.kernel.org/netdev/20261201174021.7211-6-dsahern@kernel.org/

AI tools helped prepare and test this series.

Lance Tuller (2):
  ipv6: mark restarted FIB dumps as interrupted
  selftests: net: check for silent omissions in IPv6 route dumps

 net/ipv4/fib_frontend.c                  |  2 +-
 net/ipv6/ip6_fib.c                       |  3 +-
 tools/testing/selftests/net/rtnetlink.py | 58 +++++++++++++++++++++++-
 3 files changed, 60 insertions(+), 3 deletions(-)


base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
