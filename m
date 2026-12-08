Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716494;
	b=u3sdFaiHndQX9cGD8RZke8YkdrNcmYhyOoRoBGoZJEiGqWw9KC3EjPsU2dtjpABh5jqW
	 r9o//ibrtmNTHCGpzw4YJVzUPn/Yq9TYdXntZrNd3DW9JtwPiMNAKEH9ido8tjtXcO8Lh
	 OXBEBMhOIAuOgGZn+pbi7ZihnSS2D1C7st7rx/Y/XCca2afsnF0WmhHqWiTk7eeWY3ynY
	 VEOxBomiPPVJp/laWjq1MdIt1Jr4VH3w4UJv9icewhWcspQQHYPeLmEGCZpae4cNnR76L
	 WbYD+CscQMisERFn/8vM2TdM5xWjpLAp4k0fXIY7OrpX2mvzq+7kIuSB1Fa57gKAeFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=w8dtBzm4BYN2buJcs2uOXjyHFhC5WVcwF3J9w1isCeE=;
	b=lUZxpkDQg4wLaxY6H+mAuzrsnkmTAQhG3I8u9vjb2bl9sCR9YNwtNvGIWK4bmYbjBPRV
	 wMbYGNZmfHoQM0WsqhvJu/9ulX2Wp0uSEcY+RimBU4VdYw0XsNkl89oAu2TomLqF9iHdr
	 T4UmGLViwV/OywQnIkmb0xu8I7UR0gz975LoJ/LWETUvMfb9wChpzfPv6ZdI7L4AuKuop
	 awADzf3epmPfDCEH5cvhBYIKBXGERXVKvdvjseRDmjYVA7g0Ffkp4O8EQyfA5f/3KzAyp
	 8S5T9fjjA7nzJKhDQGD4nm77ULeU+PwHuCv2uVxvgghkOthyzwRkvB13QUhJKekunSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BQjkv5Qg;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A46606A31D
	for <netdev@vger.kernel.org>; Tue,  8 Dec 2026 07:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--samagazaryan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BQjkv5Qg
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4ab8b4887d4so2649747b6e.1
        for <netdev@vger.kernel.org>; Mon, 07 Dec 2026 23:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796716492; x=1797321292; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w8dtBzm4BYN2buJcs2uOXjyHFhC5WVcwF3J9w1isCeE=;
        b=BQjkv5QgHAvmfLATENnuVSo/XqarSzRXJtUmKlaTxQAaOwOh1/sUpcem+pswJoeQED
         k7EKUHstTq+JqqumOeyVc6u3nML/KeR3KRkh1Nrye5dgXozMckS3wBgptYpUktc2Ih6N
         QpVO8vhCp3xSDhVZirUfom9UV881Fl7gcqyCN1/CNyZTofZdmF9q4IzvymIJxpUwSK7x
         ZQWVfXclG9VaPn68zovitsV0Tgo9TaxhB1MOHHx9Z0vVw+MdVSXCNiEgR4PFrtvhN8p5
         yUXBmV8y6gZ9SURC4wVMD3o5CRKArYj9y1Twn9ez4HqgdBvry+f23MVDAssqWT9stQKH
         b0Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716492; x=1797321292;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w8dtBzm4BYN2buJcs2uOXjyHFhC5WVcwF3J9w1isCeE=;
        b=Hlz1zHEzOabj7sGfZ4dT4ZpVK/pp5Hu6IQlEfM9nq378icRcEiZeDjt9e1DBhAsdoB
         re/cvudfCeV8EU1qI3x94bFem8YWNmaBHRKl38MuBnPuRFDcpbkDC46h2ygtreufBehV
         l/HvjM2/VDuKV79dQaS6/IYj/IVQOQP0mTmFTmX+wM8yVOi4IeCb/6aAjwBoDzlCmgOE
         8Xqhx7wHpzJnOj4XxmsiF8Pu7bZEMmnS08DUL8aWW17JmWZrE5a2lgoNcUT5C65clRcV
         ATytzEvUjBzerVb8XQdXlAeRacYqaoq22BydW5qXHRb6RKu+c9bnvy+14jVgx2DvEr5B
         siDQ==
X-Forwarded-Encrypted: i=1; AL+hErGMKia7H/v8Gg/MgpoHb5plTCdTU+H2ryjcuTJr7txHjLhbj+V5T9onX4aLBoNfv23pyHssfTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmrcagdiUh+IjK5qI5cGocO0Ho6wojaqwmi/Y6n1G+ud6dTQvi
	Eebaceexb411QJY7Yer7PBEB15jn+jXAOz0wXwV4AlY+dKn5vwl8gmeSPJEHSlGwKt465V0MhTT
	sCSVHz/F33Pt1Ne2Nujujuu2u81sAHA==
X-Received: from oadxh24-n2.prod.google.com ([2002:a05:6871:ed18:20b0:494:aed6:35aa])
 (user=samagazaryan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6870:6126:b0:4a6:f34b:deb9 with SMTP id 586e51a60fabf-4e3d85b8f96mr11095874fac.60.1796716492431;
 Mon, 07 Dec 2026 23:54:52 -0800 (PST)
Date: Tue,  8 Dec 2026 07:54:50 +0000
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208075450.3594767-1-samagazaryan@google.com>
Subject: [PATCH net] net: mctp: i3c: fix deadlock on device removal
From: Sam Agazaryan <samagazaryan@google.com>
To: Jeremy Kerr <jk@codeconstruct.com.au>, Matt Johnston <matt@codeconstruct.com.au>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Leo Yang <Leo-Yang@quantatw.com>, Bart Van Assche <bvanassche@acm.org>, netdev@vger.kernel.org, 
	linux-i3c@lists.infradead.org, Sam Agazaryan <samagazaryan@google.com>
Content-Type: text/plain; charset="UTF-8"

mctp_i3c_remove_device() takes mi->lock and then disables and frees the
device's IBI. Both wait for an IBI handler that is already running:
i3c_device_disable_ibi() waits for pending IBIs to be handled, and
i3c_device_free_ibi() destroys the IBI workqueue. Since commit
2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue"), the
IBI handler takes mi->lock in mctp_i3c_read(), so removing a device
while one of its IBIs is being handled deadlocks:

  INFO: task kworker/u16:0:510200 blocked for more than 31 seconds.
  Workqueue: 10-20a0168000f i3c_master_handle_ibi
  Call trace:
   mutex_lock+0x3c/0x50
   mctp_i3c_ibi_handler+0x124/0x2e0
   i3c_master_handle_ibi+0xc0/0x150
   process_one_work+0x178/0x3f0

  INFO: task sh:526818 blocked for more than 31 seconds.
  Call trace:
   wait_for_completion+0x80/0x160
   i3c_dev_disable_ibi_locked+0x7c/0xa0
   i3c_device_disable_ibi+0x38/0x70
   mctp_i3c_remove_device+0x2c/0x90
   mctp_i3c_remove+0x34/0x50
   i3c_device_remove+0x28/0x58

mctp_i3c_remove() also holds busdevs_lock, so the tx threads of all
mctp-i3c buses block behind it, and MCTP over I3C stops on every bus.

Disable and free the IBI before taking mi->lock. The lock only needs to
keep the tx thread away while the device is taken off the bus list.

Fixes: 2d2d4f60ed26 ("mctp i3c: fix MCTP I3C driver multi-thread issue")
Signed-off-by: Sam Agazaryan <samagazaryan@google.com>
---

Notes:
    Tested on an AST2700 BMC, with a test-only delay at the start of
    i3c_master_handle_ibi() so that IBI handlers are still queued when
    mctp-i3c is unbound. Without this patch the first unbind hung, with the
    report above. With it, 16 unbinds on two buses completed while handlers
    were queued, and MCTP traffic resumed after each rebind.

 drivers/net/mctp/mctp-i3c.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/mctp/mctp-i3c.c b/drivers/net/mctp/mctp-i3c.c
index 5f225999d715..15a2d670cec8 100644
--- a/drivers/net/mctp/mctp-i3c.c
+++ b/drivers/net/mctp/mctp-i3c.c
@@ -311,13 +311,16 @@ static int mctp_i3c_probe(struct i3c_device *i3c)
 static void mctp_i3c_remove_device(struct mctp_i3c_device *mi)
 __must_hold(&busdevs_lock)
 {
-	/* Ensure the tx thread isn't using the device */
-	mutex_lock(&mi->lock);
-
-	/* Counterpart of mctp_i3c_setup */
+	/* Counterpart of mctp_i3c_setup. Stop IBIs before taking mi->lock:
+	 * the IBI handler takes mi->lock in mctp_i3c_read(), and disabling
+	 * or freeing the IBI waits for a running handler to finish.
+	 */
 	i3c_device_disable_ibi(mi->i3c);
 	i3c_device_free_ibi(mi->i3c);
 
+	/* Ensure the tx thread isn't using the device */
+	mutex_lock(&mi->lock);
+
 	/* Counterpart of mctp_i3c_add_device */
 	i3cdev_set_drvdata(mi->i3c, NULL);
 	list_del(&mi->list);
-- 
2.56.1.987.g2ec0ab4260-goog

