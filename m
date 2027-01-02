Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900723;
	b=1r5E4YLtB/DJZ6WrS+3frhg92/sDcQzAqH6wiS9K925PKcWigqUN4zcwpDZQtXjp/PTw
	 SURZc1AGCoP6KmHvf/BSn2G9+1o+SA/daMS9pMCIUOlkm4o6eiS07dl+3r8u/epD7ltqS
	 BWRawyiU4AeBZR7L/ELP3anvAbMB5ieV2hVtHlcEmsLu6vxwsxs4qTpD9PXq/wxBKOTTD
	 zzE4pEhjP2kAD9iKNLBWgr1HU1iUu1BR51Y+7nXyNcDV5dUwGX0pU857xRKWsJtIYuYNR
	 Cys3UVk9eEP0yXEElHpZcxwi4EfFyAIXg6r40xhdmlYKZSJmfYot9hyZzZVcjVCt7mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=a+0fkTUUQ5kz9WOJPVJ6MovXnAPAu7o9JdBARoJcMtw=;
	b=Dg/EmnwDCiDh7atwlxSk7ya688v66rKzPgB2zFFttbbTryPKNFM4J2HBw30946IRchjB
	 hhVLJci67Y+Bv7VnKQLl2SIMvT2bd4TpJXxTQuuDsdurvB6+eP1yjYpRRaLVbhJ+eDbRU
	 ifY8sCTNKHQ66cuGeAFzxRF60IWOjn4NNSbCEeFIadoEh57NA4trwbG7e/k39CfRERGWh
	 RUM3ksIeXjUdPdrLx1FkpB+yd2DZTu18/dI6xCMK7uExqPqTNS2cO8C9fT8uE59x/18mQ
	 UowL66SqdNfGF7c7pRPjoZx+wxmm9W02SSkfmwnvPeY9yZVlEHTZxCpb9AY4pV/EH3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTITSsa7;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D954606A683
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 14:38:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D954606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LTITSsa7
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-924bb787515so85822646d6.1
        for <netdev@vger.kernel.org>; Sat, 02 Jan 2027 06:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798900721; x=1799505521; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a+0fkTUUQ5kz9WOJPVJ6MovXnAPAu7o9JdBARoJcMtw=;
        b=LTITSsa74DFz8c+0jfZAJJaNlWVeSOGxHxYKBsSOHR2fHNyCKOzD8gZ0MmAl9VQ5K2
         JlpUkLOAJX42gJkCWHU1dCi2XMGV5M3npSYjfLYrOhcsvMynl18ZxFF52R0APNoMbUKA
         7iMGZoL52nv9GgI8ymf0IXoy4rO9RyWFk1J8Sldn3GgZbf0kjrb1gnW+bxxqDDvZZzcC
         QyTl3/hvlR2fPAYdQ3Gu0UAkX4v3q9IauxBNiNVelfY9COR3YGLPL9ogfvt3g2/kmaLY
         9aO+Kki2UaFHwRBHg4WVfx24RMB5I2gIu2wf1c/VaT4BYk2JnLviTZsNmnDEqP0zrknZ
         r9pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798900721; x=1799505521;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=a+0fkTUUQ5kz9WOJPVJ6MovXnAPAu7o9JdBARoJcMtw=;
        b=HreMj4etZqlT4MDUlBCccZPZV1VKoWFTvBgYfN+w59U8yB6z6gtM/0P1vKf4YZ0gt/
         Sv426BjZlekAC82k7kKmJVzn9EXsA+NM2Pa5rcZbdpQLz4U8xEioveouuSFNk4k/F2jC
         VvJJWz9vO7g5bWedEhIrw/IjJh093XcHyDjYZRw97ti7ne4fyip5nW6QKsTN4WfGiAsD
         dcJ0FphouRuNA1GqI4qpa9THPJdwdHj1nmnjwcK+h9cGteDY2B9i1EkJxwzByhz9tvWV
         ObvAHSwflQrFYVphq5PwMzCBdW4FVpET+0RWXP7J+tWzhBxEjLZ0ropJYpEDRXf1lwvn
         uhDw==
X-Forwarded-Encrypted: i=1; AL+hErFF7zME6eeOutSZWYtBKqtCEkdfIyDNDTB/CCiPdNk1gqVrIuJWZMg72uPLvemnIA0IKZXNxiI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIrd1uHihfPOg0tR7TEyTdCNSxMdOGhdlGIV03bE8KWx22DY8D
	1KravF7BfhlTvk9hUHg5+1hi6WKkdgF6DY2I4/S5j0Wsyhg8LAnS/zmZ
X-Gm-Gg: AZFdTZdOn3oXOSoYHSHFD0CrdOILM43ry990aQ7TAkEvbzlEKOPW4pzg+mJyIhsf1Sw
	4ipIa9H5SG5tv84gKp86JKBmK77OnAmgI+QO7DEYH9pH8RFTOsRx6sWYfsgYiv+qd57QJr2M5Wd
	oLbakdka30jflCtPGnQYgfW1s4bAulnZ+fbVUmzpgeiyOMLAsaDb2S7nH8rhdCWhFB0HUxD/zeH
	pXqdSgp1qysGNZfnoI5VWuads9SO2SXHR5jp5Y3TJtl7U+a55cwYD+Tw+6IhRRuLUabUVWuL/wJ
	zIS1rwB1l4qsNb7ov1HB9C38oout8KMGS69JLTmmVfZv8td8CI/0tGYC61MxuW+TATabY22U5kH
	m9GX1I4LpfVl9bn11TuK3Ruv4OIo3MRvnxH9wcFxOPSV+J4SlnPF5A6IxeQdKjB8G+pmVq1FMLo
	xaLVHSsRAw7qx/bKJrwQIzev/MNUcjl8/hBvyQDpxVxqPXG96KeGAnIZMGdOlSPX6qOLi0ntfDT
	9Cw/FNYyuGiV0MzYzzfLXs+30vsrMwLlvr6BpsFuTwVwfGRM9SK8pjjYkRrgmW1HdC39TiQ/gbg
	QIDRKWcm7JOLhaVmWwubKbiZtKjBugQdZrUrg/U/g1LfW70qjK6XSQ==
X-Received: by 2002:ad4:5cce:0:b0:925:c0b3:48dc with SMTP id 6a1803df08f44-925c0b34e22mr662022596d6.41.1798900721610;
        Sat, 02 Jan 2027 06:38:41 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm296570476d6.1.2027.01.02.06.38.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:38:41 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Sat, 02 Jan 2027 09:38:32 -0500
Subject: [PATCH net] sctp: do not make an association AUTH capable without
 its own HMAC list
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-sctp_auth_late_enable_20270101-v1-1-d6de3b19065c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NUQrCMBBEr1L222BSiFKvIhI2cWMiNZbsVoTSu
 5sq+PlmhjcLMNVMDKdugUqvzPlZGphdByFhuZHK18bQ6/6ojTaKg0wOZ0luRCFHBf1I7l8fokV
 tBzuEaKFJpkoxv78HZygkcPmFPPs7BdnU28wjk/IVS0hb1Ib7B7JQhXX9AAoFY2qkAAAA
X-Change-ID: 20270101-sctp_auth_late_enable_20270101-6f5a05959cf5
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, 
 Xin Long <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

An association copies the endpoint's HMAC list when it is created, and
an endpoint that never had AUTH enabled has none. SCTP_AUTH_SUPPORTED
can enable AUTH on the endpoint later, and sctp_process_ext_param()
marks the peer AUTH capable from the endpoint's flag alone. An
association created before the option was set is then AUTH capable with
an empty list. sctp_auth_asoc_verify_hmac_id() takes the number of
entries from a parameter length of zero and searches past the
association, and sctp_sf_authenticate() can then compute a digest into
an AUTH chunk that has no room for one.

Cookie authentication does not prevent this. The connecting side
processes the INIT ACK without unpacking a cookie. On the listening
side, the cookie is authentic and holds the empty list from before the
option was set.

Set peer.auth_capable only when the association has an HMAC list of its
own. With addip_noauth at 0, a handshake that also negotiates ASCONF for
such an association now fails, as it already does when AUTH is not
enabled at all.

Found with an AI coding assistant. Reproduced on an unmodified kernel as
a KASAN slab-out-of-bounds read in sctp_auth_asoc_verify_hmac_id() and,
without KASAN, a panic in skb_release_data(). With the patch the same
packets are discarded and the log stays clean. A listener that enables
the option between INIT and COOKIE ECHO no longer gets an AUTH capable
association, AUTH enabled before connect() works as before, and the
SCTP selftests pass on a normal and a debug kernel.

Claude Mythos 5.2 assisted with this patch.

Fixes: 56dd525abd56 ("sctp: add SCTP_AUTH_SUPPORTED sockopt")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with a reproducer follows to the maintainers only.
---
 net/sctp/sm_make_chunk.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/sctp/sm_make_chunk.c b/net/sctp/sm_make_chunk.c
index cf5b5d390ac4..078bfa387b13 100644
--- a/net/sctp/sm_make_chunk.c
+++ b/net/sctp/sm_make_chunk.c
@@ -2052,6 +2052,7 @@ static void sctp_process_ext_param(struct sctp_association *asoc,
 				   union sctp_params param)
 {
 	__u16 num_ext = ntohs(param.p->length) - sizeof(struct sctp_paramhdr);
+	struct sctp_paramhdr *auth_hmacs;
 	int i;
 
 	for (i = 0; i < num_ext; i++) {
@@ -2067,8 +2068,14 @@ static void sctp_process_ext_param(struct sctp_association *asoc,
 		case SCTP_CID_AUTH:
 			/* if the peer reports AUTH, assume that he
 			 * supports AUTH.
+			 *
+			 * ep->auth_enable can be set after this asoc, or the
+			 * cookie it is rebuilt from, was created without the
+			 * AUTH parameters.  Without an HMAC list of its own
+			 * the asoc cannot check an AUTH chunk.
 			 */
-			if (asoc->ep->auth_enable)
+			auth_hmacs = (struct sctp_paramhdr *)asoc->c.auth_hmacs;
+			if (asoc->ep->auth_enable && auth_hmacs->length)
 				asoc->peer.auth_capable = 1;
 			break;
 		case SCTP_CID_ASCONF:

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-sctp_auth_late_enable_20270101-6f5a05959cf5

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

