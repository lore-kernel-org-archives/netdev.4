Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651681;
	b=bYTdsH0p+sy3fcMI89cG9NaEhI4kOoA56M0iTp2I/y1i2cBPzlmWA5vQBSV4f6o2S/sT
	 jZHvZG6udqThQ9e7Mdbvr4OAej+nv4rQv4+5MVyuvHeduHkvea2tF92+UhIx+IFUHfm6Q
	 FlUZH/fFLk/WZSh8r/6Qwe660wL7V8VeBFk6ROJuoa63APZrPl3VfYKsoU12FVvQZWO5z
	 D6+Qn40m8J05zEf0pkWk7kzXLHrjU0PK0qGObIkQRa24C/MJCQq5a5lkk2lHqk62mH3Vm
	 JzkNZU69lhlqXcTalBq8Br/20zcQqrFL8w24YJ923BbUkJS9XM09bHADYdBD+KEUZFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
	b=ncsvzwoa60PBA2oH+pGTOC8PvEJYE0SaNM3CDNQ8dHdGVETlwa1ZU9/27c9QsmWe2UnA
	 d51Ml5NWrdWAj5DrgACMfL90gwkOlxbyw32R6GGTrpl2aAlNZ+qn41xxggFt1yWFyyb5z
	 eR27uoX0JnlMEwQRNKbYagG+DoKzxZBJN28T2G0GBOpY2dA86hoDOyExgqx9nw+mOn67e
	 vHYcLAiru+EEHdI76RZnc+4uTgMPfB49kxGEbiH4uGceLSaUbBQfOi5/oQKuu9ivSsTwz
	 x8JaAtsTG8RM9+g56/qthSSU1ncYvyzUE2VTAq2BIpK13XgZWdbS8CCwdsoK1GLnW0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1B8606A684
	for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 17:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1B8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOAlBrZ4
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce3f051738eso4378663a12.2
        for <netdev@vger.kernel.org>; Wed, 30 Dec 2026 09:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651680; x=1799256480; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=zOAlBrZ4TVub+KY5rL+9jcJklKciVac36kWcjb8sX5Xoetl7TAS7LjZI/QddJLt31k
         RbR8auZTpCQhJCscQMsVsQdmFPfjtjN1v2tscK3UJ8ju9yWamtNceE9cIsOWU+/Jf4Tw
         +s7DDvNEIR9kpHe0sRHRcl591zcp8hGnkeX7k2vyXX8BX4pYyj+XUulCv84HWELW5673
         pjMaQk+T71YRNEPMi8aA7WV1dNH6E/5HmYNSH999jjF+PVvJU2C9XhNx7XQk+0IR3hLD
         flkJah3oY/+3OKs6xGbc90+Nv8NuhiiSBj5ZfqzFvhEH5zM7zepjbQSeAxas34norBok
         wtew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651680; x=1799256480;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L+0lR0cOlJhLshhOLm6/cRvsVqPHRackXjTxQTskGVE=;
        b=WhesgGFc35qWSx95MiwzYx+LnDyyLYH+MVZarYbjAC5kY6eT0L28hzfddjrAA/K/Bg
         30Uj8ukDo2TdFqNF+WuZdr99SWkgslyzCvAUBQf7cCbA65M7InB0eLKm15zYiWVvD0Le
         ghhyr0yJUIMOL+Vxu4gSYqMcAhL5R8ebBwPdMJPIpeXSLUYb06c5oyKwOUXQHMs+tHSd
         COPQOva5bQZI5XS1FlNOBrWB1gfHO+zig8vJeyc9ZN7t3N3MgH+YMEw4wtRXgqCOPFc/
         0g7I/QMOS0Hr8kDcVDAEHXXZ4+3Bvg5CyDlutRCQBrjjfkFexGZ1wL+6RbBMRLlZMTft
         sihA==
X-Forwarded-Encrypted: i=1; AL+hErHM9OR7gnTYK8Off6I5lyudbrrTXKoDZ+QYgnj76kj5dsDRzgFBnxh4cKFv9WUHWySeiTr4yEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmZdz1aMeXfCJW24hb8Y6xYd7TECtSJGMU7gLmN81qP6OVF7k8
	jnz64oABlmuj1giXF6FmBM0bvE9GGpHk9V31dUacDZDQLtaaLJf9beTt
X-Gm-Gg: AZFdTZeQ5kFE0adQJU885Pdkr8gla1Tql/zPYCGjbvxL6Ep03uR9Ona0ICzrKj4cgmr
	vjN1RROd3G15MgylLYmvek7uvDNt/tRuwMJQ4+DtSVzvxHgd66KyVEAqdvnQDqhnbrEwPMg+WO9
	v08aq55p3CeDO0MksZ7fvjRpLdfjw9VZ2n1n6y2dzNVYSgHu0v3vJSdLmzyMmbiagx3kT3ONxtH
	jTHuF+PwLv869zyRr8y6+/W2glZIDe5PQD4q+llrbM7PfUkAB/Z5pCZL2SQH8OhUBwmenZSPBzv
	9Ty13UI09sAIvpFuxShCCjH8ERfYGrS2qRdVlR5MkLayh5wBW3+btXzgn7cz85rxBcyI5gRXjuJ
	N2GnUh2QduTvQC+darfD0mh3sppgClpyJL+PckItzWu8zoaH62wpQJLR8hZURtwuXRUNUVkEZuT
	N86aVWpaV4nJKMPUvVHZTTdakIGmeT1lHr3Gts6PQObEbjCr+aEkituKY5u/5vhkeQvMB5gDZlX
	ETl8W5Gw5Bu6CpUSrIE+/Wx9kLz2fs+DMKzlDLOHKsomwEO3p8IxKgMXpTIBgn8+mvT6RUuV5J9
	+HOIoHLu1puEGOohoUiRL9Wugu5CG0/H0qCoq4ff7/ixuCI7h/9w
X-Received: by 2002:a17:90b:1847:b0:3bb:71fe:c159 with SMTP id 98e67ed59e1d1-3bbbb8e2c22mr21447991a91.57.1798651680245;
        Wed, 30 Dec 2026 09:28:00 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm6853644a91.16.2026.12.30.09.27.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:59 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: [PATCH net v2 0/2] sctp: fix restart on a closed socket in SHUTDOWN-RECEIVED
Date: Wed, 30 Dec 2026 17:27:50 +0000
Message-ID: <20261230172752.26618-1-w453y.me@gmail.com>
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

If a peer restarts an association in SHUTDOWN-RECEIVED state after the
socket has been closed, it goes back to ESTABLISHED: the peer is
connected to a socket that nobody can use. This was fixed for
SHUTDOWN-PENDING in 2014, and for SHUTDOWN-SENT in 2020 [1].

Patch 1 does the same for SHUTDOWN-RECEIVED, patch 2 adds tests for it.

Found in a long test sending SCTP traffic between netns, which ended
with this message:

  IPv4: Attempt to release TCP socket in state 8 000000006c59a49a

Tested with virtme-ng, KASAN and lockdep enabled: 3 of the 5 new tests
fail without patch 1, all pass with it. sctp_ifwdtsn.sh, sctp_vrf.sh and
the functional tests of lksctp-tools pass as before.

v2:
- patch 1: only check sk_shutdown on TCP-style sockets, shutdown() on a
  one-to-many socket can set it without shutting anything down (Sashiko)
- patch 2: test one-to-many sockets too, check the state of the
  association, and don't take every error for a shutdown (Sashiko)
- rebased on current net

v1: https://lore.kernel.org/netdev/20261227172253.4105668-1-w453y.me@gmail.com/

[1] https://lore.kernel.org/netdev/20200520151531.787414-1-jere.leppanen@nokia.com/

Abdul Wasey (2):
  sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
  selftests: net: sctp: test a peer restart in SHUTDOWN-RECEIVED state

 net/sctp/sm_statefuns.c                     |   8 +-
 tools/testing/selftests/net/.gitignore      |   1 +
 tools/testing/selftests/net/Makefile        |   2 +
 tools/testing/selftests/net/sctp_restart.c  | 244 ++++++++++++++++++++
 tools/testing/selftests/net/sctp_restart.sh | 100 ++++++++
 5 files changed, 353 insertions(+), 2 deletions(-)
 create mode 100644 tools/testing/selftests/net/sctp_restart.c
 create mode 100755 tools/testing/selftests/net/sctp_restart.sh

-- 
2.53.0

