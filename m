Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796282116;
	b=vFq9Dde9yxdOSeer0KZb+Hb6AuRpHer/UL40fYF/QP+ZDZLOGtY2ypbeDEJJrDoOP6a3
	 LVVeQviSy0Ah2TCLMM70gQjn3ZYmIKUhyz/dfdA1PAeeiCoBPm1oYjvAhCqNOl/8AwLwQ
	 3eEyT7e6C4ccAgt/+NYO1XrdIzChin8VNf9G/iQ8EnoYr9Bg7wKuHxCJEkplelGmA71UA
	 OqxHa9PJ0fh9NMl+qqdB5warnWcd9REhkjSxBWAiepOQtNHM5DfyaZ7OST1cTzyitxtTN
	 o3kCenSsURlTnIE6DdUZXjTzvZ3RDVttuKZzhTfze/UvnNc+y5nUqORvlBzPTONz95g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
	b=GhW+z3bDbqbYrPC9sLlhUAxkPUv0TnN8tqPmPD/Euxkb9UZBo4+I3MNptcOnrKMAqVOD
	 WdN7xAUEQTWrmWt2uZ8JI7x/sV+oT91EZZGNS4pM6p8A09VXI7iQOuB3JRaoHwoTm2CaJ
	 9nOZZb2tFqjy6iza5NoDiidoGiZuldCz7nznnn1UpZGT8SrCXnbx0AbyTWvcfwXMwTnE+
	 W8D6sAPNWdf5bl7qUfANiLbbVmpnQOv2cnhf6FA3c6dzrI7NmSTuUBdw8eaV0RbyRl0Yi
	 NwCwSxApbS44EtCMRemHAWoGdSYgF7L9GjpNLI645U0MRjGc12p0C3M+G/5ASt+opSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljDZyKNC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F903606A332
	for <netdev@vger.kernel.org>; Thu,  3 Dec 2026 07:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F903606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ljDZyKNC
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3ab4354db11so135272821fa.1
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 23:15:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796282114; cv=none;
        d=google.com; s=arc-20260327;
        b=QOxPx7PBQCslvMRTC2z498uAmILO77PMyB4U3uY3bLzbLfxUdISGdGjN/MFiqZtMCk
         6sgKuiIaXqGxva8I9IXQIr2q8aDK6gCGu9iZN8cxcR7O5aPS4XtPIbG9yVLeL72p0UZc
         T+TnT/wV6e6YcEm/tySjmHlcCBkY8qQY3bPIJ3IH/9ez0+Lvg15REigTxXRf1TbjjKl/
         CV1PcWGV4LL455i7+WqNOnH8veXYDv20T8qgVRmda6RwQt31pxCd3AZ7edtR35LLngFk
         wz45Gg47pHXI8T73lxqeFCSxjOz8kHNnZd+otqJHFg8Ellby5E8SURQxnctxaU+X4z3s
         Infw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        fh=qYyuJ4+XDZeblC60LcjbNY243KZoypkrpoee/NB5LYk=;
        b=bT/Ce17HWpLqLfUiu5RMDtx/DejQOg4ongUU9Cvi3bev8W/Dikkkl0dQpYvr1M5rdU
         Dqs9g6EIaCT6N8aDgu2dKVU4LsovstpgqAtKb8rfwGw0SOTh4N/Pg9nmDHk38oY9gcwc
         oqFGSZXP0q8EUBkvGyPHzxSrI8NnB5jbDUMN2Sjnw9NKatrKIInHLLNrGr50oZn1Sac7
         QSY5TjyRnp6EDSUw2Imp6SFwWoX8iXxg+IybPN9ss88EOBDRHc4C+DUDoy0w8hHC+HRj
         pJETOSImWcsdjLs05fhbouaxlDhVRq9PyCMjnYfisgC3bc7UNUc75rKR+98r4YPTktEN
         9ksw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796282114; x=1796886914; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=ljDZyKNCl4ALv+R/G1d+rbVz99gOVq87//gn0lkdoxA/tKoKloESdLvyg9OadK7lTB
         Icxx4GeJnSwdnQp+aIpByup5SzIUgAGH6M7qDUEXY6PF0ddKFQF5ml9nQTEQUR/ZMIsG
         FTBY3Jy+Qdyo/1/W6Z54xZm9qq/D9Fr6WeTvNK+jfzrkNlgqJEUiShYLdqmYTGyW1Q43
         Bkf1LHBxy8+fqz6mmRXvgNsMweWdwmKNHEdSHPu1ssCNI5nQIq8L+yN2R+U0HTZKHIWv
         XDXg56Jnh+Ik5VBuWJEe6U/Gn6uvKiaQ3hPSSKXd7x+qxQ1vinjdjFyQrW5o81WWO3Po
         n5XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282114; x=1796886914;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M9Vk2Cl/5hro1s2s8ciXnoXscx+VhhliPTMADJx1hH0=;
        b=N5+8ZHWNOUdseH4g1JhZT2RnbOmY36bAx7bfyXy8S7JXedIwtfJ5EP8O+EQocrEvCU
         hykx3VgogWuvx51y5iVa0abx2kDEoZqQyKG+dfcgXpDMUcYeBoXKIhxfwKYrE7xivIsF
         jyia+rxNANC5pJIbcyW+U7Rh2iuUGmHkWtAU01HDVh6MLvqKKzjFT9Y2HTjiA6U3JB7D
         J/H1YBu+bOOhXfnjNK+d+Fmelqt36LjEryr41UuvmNZDcTVaPEPaSXUQh/AP+R1L3xuH
         7QSsxR4PX682UXOBbjTCBMtQmYVECJMLJSkbTM3pvdaQ73I199jM1D6IlQkIIw9GxUdi
         c3Tw==
X-Forwarded-Encrypted: i=1; AL+hErEEfqMxiC+wkfwe4qm1OuC7kuj8QV6iaDFyCDCMD6gAP1fCDfD1rSH0ODqP9f6jeO6a3/+E6Dw=@vger.kernel.org
X-Gm-Message-State: APuU4Z92Tgtg9VmoT9eoqoQ+iyXT66LxIAy+o3p8pbo55oRSbGFioPDX
	vYGxWX24q0+93BmJaK36yXapsEAO3s5OtckyWLR09KafibH2Z5L/EP4ITGJP4/gLmHLeWWq+Tj3
	nDMi6CFkUSy3tQBi0GI/sObzMLNZ2vrg=
X-Gm-Gg: AZFdTZfYdw7TjDS+mG8/baIOesF9pdkfV1pDbW2tfeR/hy+zmd+4yIOqnWcwebHmIeH
	4dqfX0Mb53amZ6PVPgkNNKebuNH6LduolFk9fRLW+QB3CH9nV7JPiNxTZArJYXtRcxDYXTKi7y2
	gz+YlNfEp3L8clO2WL6xwJ3wKQtIIFAj6A4Da8yOZ9SnWQt4Cti3faqDStPIpskrOH0T+M/GSZo
	B6lPOinDlLDAWcGUZ15UFgqwMNiC4yz3ObYI8OfrDjyxOq3Vzqqjibt/B5PIiIdmPoU+cPdQsYY
	ZSRplNea6sySM/l3BwLbnZLgIKBJqxgplSd5NcA0bYc4iWgWpc+R18Zvp9MADvA2UCfGV82aBq7
	aKHBQZiVqpL2Vj56rWNedtEFairvAh+95xon2X1lQnx6xia5Ehv5DI0/xOYELpNWhpnJ9PCYTxE
	bvoyPs49cY82J3fxYTfuyARvSh+ZtP51vH6Mhkoh96Q8xbD2LSzY+YjtvCl0u0aOXW5m9I4a436
	tuA5UTr8helNBaVW3bZCe1H
X-Received: by 2002:a05:651c:54f:b0:3ae:25fc:66ee with SMTP id
 38308e7fff4ca-3ae7fa20a4bmr128479431fa.14.1796282113974; Wed, 02 Dec 2026
 23:15:13 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 23:15:13 -0800
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Wed, 2 Dec 2026 23:15:13 -0800
X-Gm-Features: Aa3M54rIbtKtSWuqt6v5qIDW3QtQgMe0nCNo-EEk8aXoaI4Av0vvY_O4g_merRk
Message-ID: <CALa7h7EK5ASt=i65D69S=iaGhvNRbUdt7Pm371eU87dFi9vDaQ@mail.gmail.com>
Subject: [PATCH net] nfc: rawsock: serialize SEND_SHUTDOWN and write queue teardown
To: david@ixit.cz, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bin Luo (University of Electronic Science and Technology of
China) <luob87709@gmail.com>

Commit d793458c45df ("nfc: rawsock: cancel tx_work before socket
teardown") set SEND_SHUTDOWN and called cancel_work_sync(&tx_work)
before rawsock_write_queue_purge() in rawsock_release().

However, two races remain on tx_work and sk_write_queue:

1. rawsock_release() sets SEND_SHUTDOWN without holding
   sk_write_queue.lock and purges sk_write_queue only after
   cancel_work_sync().  Meanwhile, rawsock_data_exchange_complete()
   checks !skb_queue_empty(&sk->sk_write_queue) without checking
   SEND_SHUTDOWN and schedules tx_work without holding a socket
   reference.  If an in-flight completion runs between
   cancel_work_sync() and rawsock_write_queue_purge(), it reschedules
   tx_work while rawsock_release() proceeds to drop the final socket
   reference, leaving tx_work queued on a freed sock.

2. rawsock_tx_work() checks SEND_SHUTDOWN without sk_write_queue.lock
   and then passes skb = skb_dequeue(&sk->sk_write_queue) directly to
   skb_get_kcov_handle(skb) without checking for NULL.  If
   rawsock_report_error() or rawsock_release() purges sk_write_queue in
   between, skb is NULL and skb_get_kcov_handle() dereferences NULL.

Serialize SEND_SHUTDOWN updates/checks, write-queue purging, and
tx_work scheduling under sk->sk_write_queue.lock:

- In rawsock_release(), set SEND_SHUTDOWN and purge sk_write_queue
  under sk_write_queue.lock before calling cancel_work_sync().
- In rawsock_data_exchange_complete() and rawsock_sendmsg(), refuse to
  enqueue or schedule tx_work once SEND_SHUTDOWN is set.
- In rawsock_tx_work(), check SEND_SHUTDOWN and dequeue skb under
  sk_write_queue.lock, returning cleanly if the queue is empty.
- In rawsock_report_error(), update sk_shutdown and purge
  sk_write_queue under sk_write_queue.lock.

Discovered by static analysis and AI-assisted code review.  Confirmed by
inspecting the window between cancel_work_sync() and
rawsock_write_queue_purge() via ftrace without modifying the kernel;
not triggered standalone without delay injection, and regression-tested
in QEMU KVM (KASAN, LOCKDEP, DEBUG_OBJECTS) against virtual_ncidev
teardown loops and tools/testing/selftests/nci/nci_dev (8/8 passed).

Fixes: d793458c45df ("nfc: rawsock: cancel tx_work before socket teardown")
Fixes: 7e8cdc97148c ("nfc: Add KCOV annotations")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Luo (University of Electronic Science and
Technology of China) <luob87709@gmail.com>
---
 net/nfc/rawsock.c | 44 ++++++++++++++++++++++++++++++--------------
 1 file changed, 30 insertions(+), 14 deletions(-)

diff --git a/net/nfc/rawsock.c b/net/nfc/rawsock.c
index f7d7a59..291f509 100644
--- a/net/nfc/rawsock.c
+++ b/net/nfc/rawsock.c
@@ -34,25 +34,25 @@ static void nfc_sock_unlink(struct nfc_sock_list
*l, struct sock *sk)
 	write_unlock(&l->lock);
 }

-static void rawsock_write_queue_purge(struct sock *sk)
+static void __rawsock_write_queue_purge(struct sock *sk)
 {
 	pr_debug("sk=%p\n", sk);

-	spin_lock_bh(&sk->sk_write_queue.lock);
 	__skb_queue_purge(&sk->sk_write_queue);
 	nfc_rawsock(sk)->tx_work_scheduled = false;
-	spin_unlock_bh(&sk->sk_write_queue.lock);
 }

 static void rawsock_report_error(struct sock *sk, int err)
 {
 	pr_debug("sk=%p err=%d\n", sk, err);

+	spin_lock_bh(&sk->sk_write_queue.lock);
 	sk->sk_shutdown = SHUTDOWN_MASK;
+	__rawsock_write_queue_purge(sk);
+	spin_unlock_bh(&sk->sk_write_queue.lock);
+
 	sk->sk_err = -err;
 	sk_error_report(sk);
-
-	rawsock_write_queue_purge(sk);
 }

 static int rawsock_release(struct socket *sock)
@@ -73,9 +73,11 @@ static int rawsock_release(struct socket *sock)
 		 * before the socket is orphaned to avoid a race where
 		 * rawsock_tx_work runs after the NCI device has been freed.
 		 */
+		spin_lock_bh(&sk->sk_write_queue.lock);
 		sk->sk_shutdown |= SEND_SHUTDOWN;
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		cancel_work_sync(&nfc_rawsock(sk)->tx_work);
-		rawsock_write_queue_purge(sk);
 	}

 	sock_orphan(sk);
@@ -168,7 +170,8 @@ static void rawsock_data_exchange_complete(void
*context, struct sk_buff *skb,
 		goto error_skb;

 	spin_lock_bh(&sk->sk_write_queue.lock);
-	if (!skb_queue_empty(&sk->sk_write_queue))
+	if (!(sk->sk_shutdown & SEND_SHUTDOWN) &&
+	    !skb_queue_empty(&sk->sk_write_queue))
 		schedule_work(&nfc_rawsock(sk)->tx_work);
 	else
 		nfc_rawsock(sk)->tx_work_scheduled = false;
@@ -195,12 +198,20 @@ static void rawsock_tx_work(struct work_struct *work)

 	pr_debug("sk=%p target_idx=%u\n", sk, target_idx);

+	spin_lock_bh(&sk->sk_write_queue.lock);
 	if (sk->sk_shutdown & SEND_SHUTDOWN) {
-		rawsock_write_queue_purge(sk);
+		__rawsock_write_queue_purge(sk);
+		spin_unlock_bh(&sk->sk_write_queue.lock);
 		return;
 	}

-	skb = skb_dequeue(&sk->sk_write_queue);
+	skb = __skb_dequeue(&sk->sk_write_queue);
+	if (!skb) {
+		nfc_rawsock(sk)->tx_work_scheduled = false;
+		spin_unlock_bh(&sk->sk_write_queue.lock);
+		return;
+	}
+	spin_unlock_bh(&sk->sk_write_queue.lock);
 	kcov_remote_start_common(skb_get_kcov_handle(skb));

 	sock_hold(sk);
@@ -239,14 +250,19 @@ static int rawsock_sendmsg(struct socket *sock,
struct msghdr *msg, size_t len)
 	}

 	spin_lock_bh(&sk->sk_write_queue.lock);
-	__skb_queue_tail(&sk->sk_write_queue, skb);
-	if (!nfc_rawsock(sk)->tx_work_scheduled) {
-		schedule_work(&nfc_rawsock(sk)->tx_work);
-		nfc_rawsock(sk)->tx_work_scheduled = true;
+	if (sk->sk_shutdown & SEND_SHUTDOWN) {
+		rc = -EPIPE;
+		kfree_skb(skb);
+	} else {
+		__skb_queue_tail(&sk->sk_write_queue, skb);
+		if (!nfc_rawsock(sk)->tx_work_scheduled) {
+			schedule_work(&nfc_rawsock(sk)->tx_work);
+			nfc_rawsock(sk)->tx_work_scheduled = true;
+		}
 	}
 	spin_unlock_bh(&sk->sk_write_queue.lock);

-	return len;
+	return rc ? : len;
 }

 static int rawsock_recvmsg(struct socket *sock, struct msghdr *msg, size_t len,
-- 
2.43.0
