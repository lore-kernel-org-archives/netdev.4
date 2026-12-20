Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797769841;
	b=pP0io/OfR+Uj3uVntN/pe9kVBDBR6/jM4qz7ZqriGlP/cdw4wdCIn7TIBxEFtnZctFvQ
	 lVSC975IAiIy/hVmZM2tsZ4F+DVqg3OeoE42FlJ0jOwX7JgCcQfVKKPQXvCd5rbNoRUmv
	 uHQnMNZF3LJ2+ETnpVs85EG1nyKQ+id14xgj5ZrEWG07JcCBgq+x2d4g6GSBqZy70+w2y
	 fMkUFboR2xBa/cSHjz8MpNghkpR1Rbw81ilrvgVf3xVBgWd344oxQCPdKiUUK3IEZLI6j
	 S9G6TnVob++ZDCpNg2DQoyWymKFWAI/nnW9wnUjoRhBb0k055DXL4R+LOZYcUT6p4eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
	b=j07PqbUbl32ELV0xODoW73Hxsabrj8vXN8SydC04tV4AP0j2jfmkjY9cBS6qjsp5hrNg
	 N8O7e1bAYsZd2Ot/9qlRX895RynP8m4spLetMoM1ksj02UpLcm+RlFVeLYTRhRb6pkrUy
	 R6fFKwhIEZzhzDeG4yUHo4TBGWUNz10BAC12e4tnOJsQvGgnZQXxuW9asIphWYKQLAUP8
	 xRUyNU2JwzZ/liEtxRYWWlVwBZKVcr6GfHn3cdJbiIaIVbj/WQnVNnlrSxFvEyUHftmQY
	 q+JUyDBpknsb/wW5Trx1yYPWUgfjSZeI9zaSnTRPSbiH56/T4MAAcQPyRWyppIiTd3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+08+bSN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FAD606A31A
	for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 12:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a+08+bSN
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso1419336eec.0
        for <netdev@vger.kernel.org>; Sun, 20 Dec 2026 04:30:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797769840; cv=none;
        d=google.com; s=arc-20260327;
        b=DQcG+VrOcJJuXYn0crQp81zpKn7k+oFlH4Giw+xHQy6uHGhGTUarLd8BLvkfUn0RVI
         3m0PMP0S3sLUKCGnFylphhDA+PGTagJuJ6JminLartQuz3O+V78lNOw+FnqqUhAhGNAv
         rcafzUvhIzeCpUF5RFmKy/nKwhiWU9ECiU5OmSddNS/S19PK1tNfeFOiTKnnppWDv/eD
         V6nFUJZ605pHnJ6Q2o08ADFWxdmJ6NkHKvuUicJNW5DXjIT14DPFoAIDxSLbODnjzEkn
         My1uy5MVGuiTFMJLLisUZMg9UcYqNEt8/dd4eds0K3zWKwATm+wiAlAgV7szvim8QmN5
         xHVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
        fh=OPMgDxYYZayXNaFi1eo/tcd6dkWK8VkmAJkuzSkLeBo=;
        b=rDYmNkASRB3bErT2OUfVZ5gLBMRMlRxInTD88EL4EuhW5cq6l827AhBycUg8llZ6Mj
         UqeUMdK0IFNxcJwy4fqqkEnCgdhIhUPMSNG8Lvo4QKj+dL2XQCkvDf3LsI5gEokLPA3D
         b9/zhJDCmIC+e8lYb9U1JnjFb4pdzuwxgQb9bj8ry8dOeHEOqi9P0GZFhJ9esbPGhOTj
         dabog/aRzwkETfRWTZ8VKzGBoBz56EsTGdbRB3us5f1ksGnD99CdpPfjc1EIg6X/TvCt
         8tYjrkvkmpnpCDROx6EofKs5KkdRLteU+8pT1l4c3nVH9CcT+C+8NA3roaje7ocAIFl+
         b7tQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769840; x=1798374640; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
        b=a+08+bSNt6zZCa/xDl39espDn6YL3xExUkAEW84LHSIVtwRyb6ln72bOdx/sOaCUFE
         UttZ73fYzVwnVXb8xmg0nq4OORzmnFu0eoWQO3P+2G9qb3MPwa7m3SktGG6/6dX4xhK3
         RtRNJbXIyDpzDUkh24nfvBfE4nhqOqAFOPHafUhOs9n+c6zglxhFmP6N8phvUXRN+7jS
         bqzUz7zRZzoD4oD0R8Zc5L0Rj/S9dhvTq/aW8ZBRpzUyl40xhY7c6xyKpGX8py/ghKjA
         3IXTILlg6mSiAP/9nX9ayTv3JFP5lBhoejK4PJxE6K7Lrxxi7Lc6gG5pYdlCc1b0j+9A
         tuVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769840; x=1798374640;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=l0T7QBpYpj+1TvXoZ21gD3Zs6VQMHVz7o3AmJ0VyaO0=;
        b=MTpF1Vjj9jJAW7xSNG9fGOrGmrnAxZsx4v9QCd6A5ZNb1ba+Gh5mNe9nxlaiTv2eKb
         DbK7IFC/PneF+b2vVH9GwVGRWvCoboNPwxMkpIwCofzRKM9mjRBbMnbyhNE4aFguRlb/
         qplFyA379sXj35QcAkZ6v4pIjXaowKh7+waxwIjXBFXfgL0eJEOZT+oePY8vVpm9Zt39
         Hek0VuDQAlkgeMabJHPHj0/iLtE35qQcvPFZENjUJdPb0Hdi15jP3fBtXQoQdjJFNh/8
         5gksWdUsy+SHrA+RSBQUUY/yarq2madGkc8uhKh5PKK6wFDf8hBLwVWnKx3Lj8PcyKyY
         6Nvw==
X-Forwarded-Encrypted: i=1; AL+hErEVLl4OJuHazgk6kaH4BI0t+AFW8PIEKQ7ahijUGteux07EdWmKk7BeeF8xohIh/7UKVrIEtvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUDAn4YwZlgGC18DixYp+irK12855m2jet9VvKZz2Xo2bVttNs
	JS0hJ1VuQ4GeizSoge+wBP1+650uBYbvMtW8syhQHu5UINxzPCnrcV7Krc9CDhcC50ao7S6qJ+4
	nPsUISzCgv8Ee/y9z0kBg4GvdaaOsvpM=
X-Gm-Gg: AZFdTZeYFa7i+wkMut2Hb/UJ73OHttRvCxfGM4PD9R1v4yb8W7k7DBbblAzHdqgAKgC
	48lD2MI+7dQHs6120QNY63AIR9iwP5JPOCmR1etvTfxIywQ4sDcHaJXAIaw2ovX7gq5ypNSqZjJ
	wyZ3gE1kul5/i/73P7fdTjBUpcEOK5ddb+JJwvCeh4xPKtSa5q6gnjCuFvV6PywQgZr+6LzNzH3
	zAK4z0fPtUf/SUYLNIZ+bYbguPfSFluAKJPoufKCDfNLSbl09EsGfwPgGVctc6gkyueT05LkZDx
	Ezh4wLat0KscfaLWlO9tJqQ6jbt4dTepc9E9QoR7n8X+PFKwt9CgCgv47OO6o3w1qsnfm+PT4/a
	tf+hki7LyclGt1zu37440uhJ+e08zQ2e91e2cw9cqTu4hm+IZEbSmBqbB4kBAFC+Ks0Ep0yX63y
	SGUHcUKTQVjZtpthyi4rFUHbIPGWVTFAB7YzFWQg==
X-Received: by 2002:a05:7300:f187:b0:386:ad86:21a9 with SMTP id
 5a478bee46e88-38a9d016501mr6190275eec.13.1797769839959; Sun, 20 Dec 2026
 04:30:39 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 06:30:37 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 20 Dec 2026 12:29:57 +0000
From: =?UTF-8?B?5YiY5Y2a5a+S?= <p4nda0223@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 06:30:37 -0600
X-Gm-Features: Aa3M54oNCEL4hUSu1chDzp6CnmXsbGYGQaOUiGNGpeNpZ6ZKqjmWNWMBbhnAq44
Message-ID: <CALBkoDZ1yXaHz7azYeA86N6KUeby7Cixj8nqNw3SjXBm48Lf=A@mail.gmail.com>
Subject: [RFC PATCH] smack: take the socket lock in netlabel paths
To: Casey Schaufler <casey@schaufler-ca.com>
Cc: Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, serge@hallyn.com, 
	Eric Dumazet <edumazet@google.com>, linux-security-module@vger.kernel.org, 
	netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: BohanLiu <p4nda0223@gmail.com>

smack_netlbl_add() and smack_netlbl_delete() replace and kfree_rcu()
inet->inet_opt while holding only bh_lock_sock_nested(sk) (i.e.
sk->sk_lock.slock).  do_ip_setsockopt(IP_OPTIONS) guards the same
pointer with lock_sock(), which sets sk_lock.owned = 1 and releases
slock, so the two paths are not mutually exclusive.  A concurrent
connect()/sendmsg() hitting a host-labeled entry (or fsetxattr of
security.SMACK64IPOUT) can read the same old ip_options_rcu pointer
that setsockopt(IP_OPTIONS) is replacing, and both paths end up calling
kfree_rcu() on it, causing a double free in kmalloc-64/96.

Two details hid this from lock debugging:
  - lockdep_sock_is_held() ORs sk_lock and sk_lock.slock, so
    netlbl_sk_lock_check() does not reject slock-only callers;
  - cipso_v4_delopt() hardcodes 1 as the rcu_dereference_protected()
    condition.

smk_ipv4_check() calls smack_netlbl_delete() under rcu_read_lock(),
which is why the slock-only pattern was used.  Hoist the delete call
out of the RCU read-side critical section (no RCU-protected pointer is
referenced after rcu_read_unlock()) and take lock_sock() in both
smack_netlbl_add() and smack_netlbl_delete(), matching what SELinux
does in selinux_netlbl_socket_connect().  Also re-check and clear
ssp->smk_state while holding lock_sock() in smack_netlbl_delete() to
avoid racing with smack_netlbl_add() or another delete call.

All callers (smack_socket_post_create(), smack_inode_setsecurity() for
XATTR_SMACK_IPOUT, smack_socket_connect(), and smack_socket_sendmsg())
run in process context before the protocol layer acquires the socket
lock; sock_create_lite() leaves sock->sk NULL and returns early.

Fixes: a2af03188507 ("Smack: Set socket labels only once")
Cc: stable@vger.kernel.org
Signed-off-by: BohanLiu <p4nda0223@gmail.com>
---
Note: Verified against commit 015013480 with git apply --check and
scripts/checkpatch.pl --strict.  Compile and runtime testing of this
patched build (e.g. KASAN + LOCKDEP + PROVE_RCU + DEBUG_ATOMIC_SLEEP)
has NOT yet been performed; hence marked RFC.

Details and reproducers have been sent separately to the maintainers
and security@kernel.org per Documentation/process/security-bugs.rst.

 security/smack/smack_lsm.c | 35 ++++++++++++++++++++---------------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/security/smack/smack_lsm.c b/security/smack/smack_lsm.c
--- a/security/smack/smack_lsm.c
+++ b/security/smack/smack_lsm.c
@@ -2629,8 +2629,7 @@
 	struct smack_known *skp = ssp->smk_out;
 	int rc;

-	local_bh_disable();
-	bh_lock_sock_nested(sk);
+	lock_sock(sk);

 	rc = netlbl_sock_setattr(sk, sk->sk_family, &skp->smk_netlabel,
 				 netlbl_sk_lock_check(sk));
@@ -2644,8 +2643,7 @@
 		break;
 	}

-	bh_unlock_sock(sk);
-	local_bh_enable();
+	release_sock(sk);

 	return rc;
 }
@@ -2659,7 +2657,7 @@
 static int smack_netlbl_delete(struct sock *sk)
 {
 	struct socket_smack *ssp = smack_sock(sk);
-	int rc;
+	int rc = 0;

 	/*
 	 * Take the label off the socket if one is set.
@@ -2667,15 +2665,14 @@
 	if (ssp->smk_state != SMK_NETLBL_LABELED)
 		return 0;

-	local_bh_disable();
-	bh_lock_sock_nested(sk);
-	rc = netlbl_sock_delattr(sk);
-	bh_unlock_sock(sk);
-	local_bh_enable();
-	if (rc)
-		return rc;
-	ssp->smk_state = SMK_NETLBL_UNLABELED;
-	return 0;
+	lock_sock(sk);
+	if (ssp->smk_state == SMK_NETLBL_LABELED) {
+		rc = netlbl_sock_delattr(sk);
+		if (!rc)
+			ssp->smk_state = SMK_NETLBL_UNLABELED;
+	}
+	release_sock(sk);
+	return rc;
 }

 /**
@@ -2696,6 +2693,7 @@
 	struct smack_known *hkp;
 	struct socket_smack *ssp = smack_sock(sk);
 	struct smk_audit_info ad;
+	bool clear = false;

 	rcu_read_lock();
 	hkp = smack_ipv4host_label(sap);
@@ -2715,9 +2713,16 @@
 		 * Clear the socket netlabel if it's set.
 		 */
 		if (!rc)
-			rc = smack_netlbl_delete(sk);
+			clear = true;
 	}
 	rcu_read_unlock();
+
+	/*
+	 * smack_netlbl_delete() takes the socket lock and may sleep, so it
+	 * must not be called under rcu_read_lock().
+	 */
+	if (clear)
+		rc = smack_netlbl_delete(sk);

 	return rc;
 }
