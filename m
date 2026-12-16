Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454246;
	b=Wi007QlG4DRSVIyAb8Qz6ieg3teaGET3teiKwlEYdnlSguZFb29yklfFpYOkb5k38k6N
	 /s2uwPivCMy3kPXTd96gaiUgVITRcltDurg0Hy8aawoAUXSrumyG6eroq5kvYEV2LuZOz
	 h35TZphjhttip6RLdFJvT8VnJNM0ZwMUyLF4LQP70jeuVEevHh7iqJp0ac1E/91A6wO53
	 qpPos1WI6TSll0F9ce5R8CFlYuj33fNZmT+Ktc1dMSDE1EXRy3LvOEAiId44I982wmCxE
	 zmv2ayv6WViGXv2lEjm1jYYFxV1OegK1iKPKskNdcbs3glVh6rcH/PQQ0ksEjg9mrLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
	b=SIo7imU0TiswEPR6Cw8gWFQrnl1PRKaAxyc6cFkIdI6owDecT8sNC5yFzsevdW8kIDtw
	 23HdwpzP6M/mhg8Y/0Kk9LaCg8Q4fguvySJWB9n7ftbhprcQ3NHDZH1LQyNeiYqxlvBuM
	 gpv17pXv6l6TmmAgln+sJbRo7HEyr+/5hGg7KDUhJfT48otAyqNexINiPjCHVw+ihWpw5
	 Gp8deIfo3SooT6bNQQ17cbgzaXbU1VzMWrva5sd/7YJl1VWmEF5ZKJkjCs3l0mJ4iP0Qh
	 3mZaZeBtTZ+L4HAX8LIj4yiWY0o7fzR6BhR+Dz2v5l75Ki43GTNepW9emzG+I/UTWBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhvNK8AR;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37ADC606A33C
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37ADC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LhvNK8AR
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso11928a12.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797454244; x=1798059044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
        b=LhvNK8AR6cQOifk4k4pqimwfDz2PAmYcAzjcoyA2nF7adn5kcb/I+xFwsuB4Xd8yTj
         7bIeSOcLHxwzcaH8PyPxMBviZ+1s1ozui0/MDPoVYauiEb8Vcf9uWJ0dJ1JOfqnBdVvJ
         xY5hDZdmza1IWdhdKisxpU4G7vtiyCj1YgHYe3KlfskvOS5qkeQo3TqpVWrCP7Nn/pcR
         uMezZX/uh7QbdWD/PIOCKBvpaY3i57O81EsYUVlb+W4qvVcPOwdj1eA/0hAmMm5PiQkB
         4t9kzUqn6xs2kQ05/Ze2WjNQV8ASS/b4oZOaNoCC5UDvylUoTa9JWq9xZpD5vyPVpil3
         BTiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797454244; x=1798059044;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XyUpl3FaoNMob4l5FuV07ihb0s9o6QdAJ/g9uLpE6Os=;
        b=PWfE4ojWXACgkglNUZ05AT2y4qOXsqJ4B7N4J5iLFbdp7n5BaG3a4bdIh1Q6gVZVPe
         ejY6e7y846hZKimnK5ussmCfRXra/yT004EKbnqjXmS/8mIzTsTZFHDDyc7fqC/zz4Qe
         MaP/waTF4Mrd6lIO7yEPY2CCIzg/01NCgNHC27zv/Z5H9sbHYpd1bguyqVV6Ki0yt1HY
         6ozDoRmK3JY7ZZHKxWfr7abyeMgahZlOTonFlh0EpjUQLzLGmoqhInLxTkOKlNpfL1ZX
         DzgykzehX73TJ6GdF7PnNZjf29Ym8etuJngtWrW+88QYZVAit1dzlR1RH26BEC0UFAA0
         4RwQ==
X-Forwarded-Encrypted: i=1; AL+hErHvzuxuVwRG47MgZjDjVazJ6WpIChKWweFeO0FvzFCVdJjRf5Jb0p4rckYDVheWkZisynm1bMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgLRzy8IifkMzHbzjsdiBu783pTGN+LvttQKOq4o/x7fhgyEa3
	cKgcSoX8/yqF9I699kwkt1aLkMAH/baFhKC8Qxqt0sWhgJDzQTJhD/c=
X-Gm-Gg: AZFdTZf7NYPT6ZB2Mra8tE5iAtFUpCb3IiCmZ7UtuPcDj/l75o9cuFcr0LveC+pBIKi
	BoLdauxzAYSYE7ztGUHDVzmeksk/KZv2e7VdYP5lm09Nn5iJvVKh8tG69+PY9MrKYKM4YHMl5G+
	IVoYG9Ii3tj6Y+dwF30hPHIUch+gPzBXGEF7pt6+h3UEEnRttwxAKaLbGAh9EMPKvPKGtAuGMNF
	laLSxZpTvoDeKCvDntiDBr1G81QIsvcMqGT9uzaQhpKOlhjUfGqrrrsT8HR8XrRIxuD93bAQO9a
	SMgh295j5+DVnW5R1T6SfnJSqlg3fObJsOBfVbkc7iavi8mApCLrfol7Z0G9c3TuMiW25BhNVGJ
	OrTrPduyHeIO/j6Ov8umOUP+SWlfKmmws6tS6SqPnZdMe3NKxGtcxDkWrh8zGz6wypb+E8xCeGU
	j7H2+ugVUOqPq/KpCsdAteoFX6lSTxTh+T/BY7l+/S2cdGR6MSdArngodVmIBjWtiMF0WLIaKwO
	jFR47rXvdc794yMXNtbD3M+TUtRX0cmfV5aURh6FVj3Or3B0mazxCdDLpyUY5iXBuEpr/EWalzC
	+mB13tjo5XQnTrSNWC3Wgk6qME8Sk6Xgk3DSLGxz+PEH1258x78ZkEgxfkWVvJYss/s8jWNmOnL
	7eB9clMWRlNq1D5TH1IA3xvVssVEGuFnVbjf3
X-Received: by 2002:a05:6a20:a109:b0:3d3:ae40:51e6 with SMTP id adf61e73a8af0-4285f899139mr3562121637.26.1797454244400;
        Wed, 16 Dec 2026 12:50:44 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm4092001a12.4.2026.12.16.12.50.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 12:50:44 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Simon Horman <horms@kernel.org>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] sunrpc: Use rpc_release_client() in rpc_clnt sysfs show handlers
Date: Thu, 17 Dec 2026 04:50:37 +0800
Message-ID: <rc-900-20261210-vc-488-5dd97499df94@gmail.com>
X-Mailer: git-send-email 2.50.1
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

rpc_sysfs_clnt_version_show(), rpc_sysfs_clnt_program_show() and
rpc_sysfs_clnt_max_connect_show() take a client reference with
refcount_inc_not_zero() but drop it with a bare refcount_dec(). If the
owner drops what would be the last reference with rpc_release_client(),
e.g. from rpc_shutdown_client() on NFS unmount, while such a read holds
its reference, the owner's put leaves the count at 1 and the reader's
refcount_dec() takes it to 0, which only warns and saturates the
counter. rpc_free_client() then never runs, so the client stays on the
per-net client list and keeps its transport, parent client and sunrpc
module references. The files are world-readable, so any local user can
supply the racing read.

Drop the reference with rpc_release_client(), as the debugfs and
rpc_pipefs readers of cl_count do. Removal of the client's sysfs
directory is already deferred to rpc_free_client_work(), so a show
handler that drops the last reference does not wait for its own file
to be removed.

Fixes: 88efd79c3f1d ("sunrpc: Add a sysfs files for rpc_clnt information")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y, CONFIG_SUNRPC=y, CONFIG_NFS_FS=y (object only, no new warnings).
Not runtime-tested.
Independent of "SUNRPC: set sysfs back-pointers before publishing the
kobjects" (https://lore.kernel.org/r/17858404-B0C8-4FF0-B3D0-9320DB4DB8E4@stu.pku.edu.cn),
which fixes the publish side of the same attributes; the two touch
different hunks and apply in either order.
Trigger: any local user reading /sys/kernel/sunrpc/rpc-clients/clnt-*/{rpc_version,program,max_connect} (0444) while the client's owner drops its last reference; the teardown itself comes from root (umount) or kernel-driven client shutdown, not from the reader.
Found by our LLM-integrated static analysis tool under development.

 net/sunrpc/sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/sunrpc/sysfs.c b/net/sunrpc/sysfs.c
index e638b92b7ad1..5d7dca043b77 100644
--- a/net/sunrpc/sysfs.c
+++ b/net/sunrpc/sysfs.c
@@ -108,7 +108,7 @@ static ssize_t rpc_sysfs_clnt_version_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%u", clnt->cl_vers);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 
@@ -123,7 +123,7 @@ static ssize_t rpc_sysfs_clnt_program_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%s", clnt->cl_program->name);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 
@@ -138,7 +138,7 @@ static ssize_t rpc_sysfs_clnt_max_connect_show(struct kobject *kobj,
 		return sprintf(buf, "<closed>\n");
 
 	ret = sprintf(buf, "%u\n", clnt->cl_max_connect);
-	refcount_dec(&clnt->cl_count);
+	rpc_release_client(clnt);
 	return ret;
 }
 

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
