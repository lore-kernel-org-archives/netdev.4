Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797097274;
	b=2ZtpR2Sx7c4f56TlEAisomYrOAfT2GHMU1Izcj+4abPTnsx3BacaifSjhvbBZOhX89sa
	 FHKU0rLO92gL8L5SxejYbgHXiWXecMJYPvjkezuqKNK6zB27E5vIudeH8aOgBjzX9jnSY
	 SvZTiX3PuvYa0pYZsmg7ZoZwdXQINFAYuSlCvhM7ME0zBEHqRV32pBRMjbEYYNmV4ZJqZ
	 HrVB0P5f0bXTzbqxHhHJufuyHrKObFDYKVdOxHw9xVMeOJcaD6I8KD69ZQiIP1wXBGSqz
	 2u+cMmnA/JJtn6TSlmxi48xxqbvhEibeAKLmZC6RWXG738qKexudZSQDu/pJ4IEw0Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797097274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H1Bx46mUYWwj7fYqheSs9hTOYAfDg0XH8oa9A98yrGw=;
	b=gsaOhOHejI3naRcw+oSuFppnf9mPWKLy8ywJHLOExGv8Cb1RfSaAJD455lnZp3xw3vlW
	 3QbqOxTFKXJgJy9GvLnscOmSo0ASUE/HecIeKR8bQ1XLZ+o3FpwcXIl6IBH/TbiWR8Rnn
	 dcWTwOKSvWf7vlaYXkdERPOT1zOQGwFhurFbtHdex0qED0Y/cSM/iOH2KCxbdfQ+caEye
	 BUMjh1FvDZUmFDpCgNv0CwOoY7PwdxikzV8NrrkJBzP7bl30el4hHIWpJdPT8pEQWgEWv
	 fUdkyNSl5tN4TCmux1GtmFrciZ9cZEv1LSxmtHP68HXFKTlJDAX2VOzLLn/9vox4N+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LtbM8/a/";
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AC4606A31A
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 17:41:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LtbM8/a/
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f402a5e13bso15590335ad.0
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 09:41:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797097273; x=1797702073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H1Bx46mUYWwj7fYqheSs9hTOYAfDg0XH8oa9A98yrGw=;
        b=LtbM8/a/ipitTFJyhEm8mCCjM2ucH4VnjavR9srT/sONKh54FU6fFmN/mjFBaVoxHl
         0Ak0tzt7HWeoM/9E/tArYs05l1uCCgs/RqvRcCnMVu+mEW+fjsNVZeWIcQ+CUxrPyftM
         vL3V2OwaggMmkvoVAp2uPUG2vJ9O2tVVEBG92gPhHHAqzJ6gy85zcQO+gM22KyNDOSW3
         adCyzpMwV+mrQyppDc8S3CVrsfzHHspf1KYbF2CXZNXUvXybDeVpgn1S8MOtjS7+SfEy
         oJJgV7zrmydd0viSGzOaxefJtKpOdixsxWCHlLS4w52b7ZntzRnBuhD/vmRht0nMEqjd
         yTSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797097273; x=1797702073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H1Bx46mUYWwj7fYqheSs9hTOYAfDg0XH8oa9A98yrGw=;
        b=1zbasQwih4dQC7udnH3fJ6Uj/1ZhQnPnJfN01Pg4lD8XSl5BSqBardOYJOWovtC3dz
         ehNSLrFl6Cobhlg0ZVqRg7ioX5gcZemH4RLnpiwjWDLdmzNOD5K8iNSslOImZrJGOMqS
         k18IWpbZQrMlK2MfN7gbuSUtIRRdIh/IyqmlBosjb/sDXzP7eNuQiCEhGyJuVxkXXY16
         PJRQlZ5REMoMg2iBIXhsaFcpFyebgOGWmZgTFly/urLbj4xDlWWKlhan0554QvyXSVIT
         4TGqaAA83VhLBIylQwojkxA87yUEF+KGNZvfvI1OT/dbNbrUSXp0Icz4UslTaRJs2Ls2
         zSiQ==
X-Forwarded-Encrypted: i=1; AL+hErEU//cfni1elkSbr7KtGHODltd7TbqMfquJrWx2pPQKJhX15gpeKv+E5RJ3l12Qg66bz9E98FE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZsuDuuh6+0yPw5MqQ0bGNzMcD25OUXEfYrQp7xZDInCE3e1uG
	S6rT8kwl146cnOMZLW4RzJvtoBF2xrsD9fO6X1plYZV3B7yjn/JLQDdOPnvlStLk
X-Gm-Gg: AZFdTZe4m3O1NiqBR8QCVRRJnOLbBD+22/hGKUf0DxIsAVU4pfd6BZ3HzY0StWcaiMM
	kjHBoBs1JRHTmjM8RUS3FeplRulZBH9iswTp3fc/K/ifftmfjplIxcTNaZQ8LXhgrBq7uX0O6aa
	grdQIjQjlYWwGk/K04By70qkNIqWCaRqAkjJpPCATmSA9xQ0puWKTY+fcFR5v6zILg7LxTfGOR9
	kiOlxcnDRUn8vYsTN64H5sJx3TEjj6WZOTkH2MJ408gB9SycezjKJKcfIQIP4lIKOxHNdqzgZD9
	/8LD1DcCPqvmM+gFwnU3q27wwnk8eKCFfDULU0a0SOO36XuDGRjNtUKLp4k6EdreJN1GlgYkIUa
	BV9Q0no/UVDIgZo5KCBZbCjVWkyAluvcTJn8nr3C2PAtihJ1/ZCYAQsw0N8l1ioKpyeVcklujc0
	fv7uUxxD/g6X4jxoa6XmYON655zGT++qCzmoS8Hm6+qb2csNLQxN+OLY6yb0y8KnRLKc5yt3LDz
	H1LTcspwO8pYAYwQnh2Mqi4eAv/G+2PRXghBGMyzQkVXyNod+c4TaGdRvZzuPJ/NKQK53BXGG1U
	rSuEU38kNS0IjLygeEe8PTqa0LlN910sCSa02tCNU+zeDq7ACQUB64SJcyyAzhg/rnVfabTMKWh
	D9IRFSR1J29jgz8DYjl6Nk04jS3oZZvgfr/b0UfXrDJPLCGv8Uc8RvAJsYMZTdg==
X-Received: by 2002:a17:903:18a:b0:2ed:118e:7fa3 with SMTP id d9443c01a7336-2f4a92d7b88mr11732685ad.39.1797097273171;
        Sat, 12 Dec 2026 09:41:13 -0800 (PST)
Received: from localhost.localdomain ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b9586bsm6094015ad.56.2026.12.12.09.41.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:41:12 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: dhowells@redhat.com,
	marc.dionne@auristor.com
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	netdev@vger.kernel.org,
	linux-afs@lists.infradead.org
Subject: [PATCH net RESEND 0/1] rxrpc/afs: use-after-free in afs_rx_new_call() via the cache manager port
Date: Sun, 13 Dec 2026 00:40:49 +0700
Message-ID: <20261212174051.127-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.3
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

Resending to netdev. The first posting on Nov 24 went to the rxrpc
maintainers and security@kernel.org only and got no reply; the bug was
found with an AI coding assistant, so it is public anyway. The patch is
unchanged, rebased onto net 035e85510185 where it applies cleanly, and
retested there.

Affected: v6.15 (40e8b52fe8c8 "afs: Use the per-peer app data provided by
rxrpc") up to net 035e85510185. Reproduced on v7.3, mainline
20eef29b7c84 and net 035e85510185; the lower bound is from reading the
history.

A new service call on an already aborted connection is completed, and kafs
notified, before ->notify_new_call() has run. kafs frees its afs_call from
an unbound workqueue and afs_rx_new_call() then uses it. Details and the
KASAN report are in the commit message.

Conditions: kafs built in or loaded (the cache manager socket on UDP port
7001 is opened when kafs initialises; no mount and no keys are needed),
SMP. The sender needs to reach UDP port 7001: three packets per attempt
(DATA, connection ABORT, DATA on another channel), no credentials, no
reply needed. With KASAN on 2 CPUs it hits on the first attempt and the
I/O thread for port 7001 then dies with a general protection fault.

Reproducer: C source using a plain UDP socket. Available on request.

Tested in QEMU with KASAN on 20eef29b7c84 and again on net
035e85510185. Unpatched: KASAN report on the
first attempt, and CB.Probe is no longer answered afterwards. Patched:
3000 attempts without a report; CB.Probe and CB.TellMeAboutYourself are
answered before and after those rounds; 75 seconds of randomised packets
at port 7001 gave no report. W=1 is clean for the touched object;
checkpatch --strict is clean.

Not tested: kernels without KASAN (so the effect of the two stores into
the freed object is not known), an afs mount with real fileserver
callbacks, non-x86, versions older than v7.3.

Threat model: an unauthenticated remote peer causes a kernel
use-after-free and the loss of the kafs callback service, so I read it as
a vulnerability. It only concerns machines with kafs loaded and port 7001
reachable, and has only been shown under KASAN.

The fix was drafted with an AI coding assistant; this is stated in the
commit message.

Lee Seong Hyeon (1):
  rxrpc: Fix use-after-free in afs when a call arrives on an aborted
    conn

 net/rxrpc/call_accept.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)


base-commit: 035e8551018552be3eb2fd78c886a0f09d24363e
-- 
2.53.0

