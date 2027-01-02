Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.125.0.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798909569;
	b=4OBcuNV+7hd2is8ZCVloZFQKgUG3BDWvmHtz9rMWMgosAfzbJMNne/p9Qckz0NXYdMPs
	 oaUn0VkOWS+eiUzcSH47FXiWpIlBPhiZ3UQk78xw5x4STRG5hW16xDqPiWpmDrkkCNhM/
	 IDedCZxptA6RamebcGXH4nuX18t3DF5nVLRqGDzs9Wb3nSCaxsaOwcltIlSufWLovStg+
	 J5UZ0aKYc2eha9hrAWNWumRy0Pts8c9bVKnSAHQi8CWUAjym6Bmh9DDKp+ciVfnBWjPhT
	 P8gq6b4UO0y/7tJd6iAKyRfb2ULxxLMyWfhDNK1AfaKadhnGBasMDkjaM875B8Js1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798909569;
	h=DMARC-Filter:DKIM-Signature:X-MDAV-Result:X-MDAV-Processed:Received:
	 X-Spam-Processed:X-MDRemoteIP:X-MDHelo:X-MDArrival-Date:
	 X-MDOrigin-Country:X-Authenticated-Sender:X-Return-Path:
	 X-Envelope-From:X-MDaemon-Deliver-To:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-MDCFSigsAdded;
	bh=UbDigsqKQ/XqDIiRWZYicezdYH15ySF4XO2MuDtV1cQ=;
	b=2hufmJQAHkBz5mIc3qxnIKyL6nfZPmPR2HY5wifWUPzFeB7ePsn9miwduNwFyna552Ny
	 OIiIBf6iy0ubmuHBBInJL26gSFcI5pvzWoQtnUDDLjx0riKphjsArFjPJCjFVV8uUdTQI
	 7wwzmRnJPd/rWmJnOpDOCB7L5o07V7SHDS/XayLwsI5fgPsrzPmXc0dg5CSvqX5U+DyZd
	 /HfliOPgFEpKuI7dqG5VE3aEyOqPPh1UltO8VYv8tBG0qt6Ms1xK5umUEbTnq+PplDUv+
	 EVONJ/5c3pz1ysrvO4UxQDp7ym9r7EpYP/aMYSQDpvBX9yUibwphMz0aqls2MFugJ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=auristor.com;
	spf=pass smtp.mailfrom=auristor.com;
	dkim=pass header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=D5tavwvT;
	arc=none smtp.remote-ip=208.125.0.237
Received: from monticello.secure-endpoints.com (monticello.secure-endpoints.com [208.125.0.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A81606A31F
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47A81606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=auristor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=auristor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=D5tavwvT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=auristor.com; s=MDaemon; r=y; l=11880; t=1798909518;
	x=1799514318; i=jaltman@auristor.com; q=dns/txt; h=Content-Type:
	Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	Content-Transfer-Encoding:Message-Id:References:To; z=Received:=
	20from=20smtpclient.apple=20([23.234.103.49])=20by=20auristor.co
	m=20(208.125.0.237)=20(MDaemon=20PRO=20v26.5.2)=20=0D=0A=09with=
	20ESMTPSA=20id=20md5001006096363.msg=3B=20Sat,=2002=20Jan=202027
	=2012=3A05=3A18=20-0500|Content-Type:=20multipart/signed=3B=0D=0
	A=09boundary=3D"Apple-Mail=3D_1DD95323-C761-4B52-A162-B5FFD2174C
	6E"=3B=0D=0A=09protocol=3D"application/pkcs7-signature"=3B=0D=0A
	=09micalg=3Dsha-256|Mime-Version:=201.0=20(Mac=20OS=20X=20Mail=2
	016.0=20\(3901.300.60.1.1\))|Subject:=20Re=3A=20[PATCH=20net=202
	/7]=20rxrpc=3A=20Fix=20the=20handling=20of=20a=20shorter=20SACK=
	20table=0D=0A=20in=20an=20ACK|From:=20Jeffrey=20Altman=20<jaltma
	n@auristor.com>|In-Reply-To:=20<20270101004623.2197878-3-dhowell
	s@redhat.com>|Date:=20Sat,=202=20Jan=202027=2012=3A05=3A44=20-05
	00|Cc:=20netdev@vger.kernel.org,=0D=0A=20Marc=20Dionne=20<marc.d
	ionne@auristor.com>,=0D=0A=20Jakub=20Kicinski=20<kuba@kernel.org
	>,=0D=0A=20"David=20S.=20Miller"=20<davem@davemloft.net>,=0D=0A=
	20Eric=20Dumazet=20<edumazet@google.com>,=0D=0A=20Paolo=20Abeni=
	20<pabeni@redhat.com>,=0D=0A=20Simon=20Horman=20<horms@kernel.or
	g>,=0D=0A=20linux-afs@lists.infradead.org,=0D=0A=20linux-kernel@
	vger.kernel.org,=0D=0A=20stable@vger.kernel.org|Content-Transfer
	-Encoding:=20quoted-printable|Message-Id:=20<06DB57FE-91E2-49EF-
	879A-577254CA4FF0@auristor.com>|References:=20<20270101004623.21
	97878-1-dhowells@redhat.com>=0D=0A=20<20270101004623.2197878-3-d
	howells@redhat.com>|To:=20David=20Howells=20<dhowells@redhat.com
	>; bh=UbDigsqKQ/XqDIiRWZYicezdYH15ySF4XO2MuDtV1cQ=; b=D5tavwvTI7
	+ulIe2QhxezSHZzfGFVn+CdIYziaGuQPFnmD6DRyw7CgrodBnV8gjzslW1H0n5SX
	2bPvmtfDcsxEpcOuqJTyp3C1ygvZxxU9P04qMt/WSf4Rmsh6xVBZA02lXpmIYJZM
	uT86eqZbXySq5fFFyO1aMYRmUJ4puIX28=
X-MDAV-Result: clean
X-MDAV-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 12:05:18 -0500
Received: from smtpclient.apple ([23.234.103.49]) by auristor.com (208.125.0.237) (MDaemon PRO v26.5.2) 
	with ESMTPSA id md5001006096363.msg; Sat, 02 Jan 2027 12:05:18 -0500
X-Spam-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 12:05:18 -0500
	(not processed: message from trusted or authenticated source)
X-MDRemoteIP: 23.234.103.49
X-MDHelo: smtpclient.apple
X-MDArrival-Date: Sat, 02 Jan 2027 12:05:18 -0500
X-MDOrigin-Country: US, NA
X-Authenticated-Sender: jaltman@auristor.com
X-Return-Path: prvs=1827c3e134=jaltman@auristor.com
X-Envelope-From: jaltman@auristor.com
X-MDaemon-Deliver-To: netdev@vger.kernel.org
Content-Type: multipart/signed;
	boundary="Apple-Mail=_1DD95323-C761-4B52-A162-B5FFD2174C6E";
	protocol="application/pkcs7-signature";
	micalg=sha-256
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.300.60.1.1\))
Subject: Re: [PATCH net 2/7] rxrpc: Fix the handling of a shorter SACK table
 in an ACK
From: Jeffrey Altman <jaltman@auristor.com>
In-Reply-To: <20270101004623.2197878-3-dhowells@redhat.com>
Date: Sat, 2 Jan 2027 12:05:44 -0500
Cc: netdev@vger.kernel.org,
 Marc Dionne <marc.dionne@auristor.com>,
 Jakub Kicinski <kuba@kernel.org>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>,
 Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <06DB57FE-91E2-49EF-879A-577254CA4FF0@auristor.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
 <20270101004623.2197878-3-dhowells@redhat.com>
To: David Howells <dhowells@redhat.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-MDCFSigsAdded: auristor.com


--Apple-Mail=_1DD95323-C761-4B52-A162-B5FFD2174C6E
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

> On Dec 31, 2026, at 7:46=E2=80=AFPM, David Howells =
<dhowells@redhat.com> wrote:
>=20
> There's a potential problem in the Rx ACK parser in which two ACKs are
> received for a call such that the second one has a shorter SACK table =
than
> the first that doesn't cover as far as the first one did (e.g. the =
first
> ACK covers packets 1-100 and the second ACK covers packets 1-50, =
leaving
> the state of packets 51-100 unmentioned).

The example of 1-100 shrinking to 1-50 spans two txqueue segments.  Does=20=

the existing code modify the content of the second segment when the=20
subsequent shorter SACK is received?   Perhaps limit the example to =
within=20
a single txqueue segment.=20

> In such a case, the flipped-ACK checker may see some ACKs being =
reneged and
> becoming NAKs and the calculation of the number of new NAKs will be
> negative, though the value isn't used beyond seeing if it's greater =
than
> zero.  The ->nr_reported_acks and ->segment_acked values will then =
revert
> to the shorter ACK's table, even though we may have ACK'd packets in =
the
> queue.
>=20
> Fix this by reducing the mask that we're checking for flips to just =
those
> old ACKs that we already have (which may be all of them), stopping the
> "new" ACKs subtraction from going negative and only updating those =
ACKs in
> tq->segment_acked that were in the SACK we're parsing.
>=20
> Soft ACKs that are beyond the smaller SACK table are left marked as =
ACK'd
> until a future ACK packet provides an update.  They are not considered
> reneged.
>=20
> This issue was found by AI code review and in theory may affect the
> operation of RACK-TLP and congestion control as well as causing =
unnecessary
> retransmission, but hasn't been observed.

It is worth mentioning that there are no known rx implementations which =
can transmit a SACK covering sequence number N and then send a =
subsequent SACK that doesn=E2=80=99t cover sequence number N.  It is =
possible for two ACKs to be received out of order but that is not the =
case corrected by this change.=20

> Fixes: 9b052c6b92f9 ("rxrpc: Use the new rxrpc_tx_queue struct to more =
efficiently process ACKs")
> Link: =
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261124161302.4044422=
-1-dhowells%40redhat.com
> Signed-off-by: David Howells <dhowells@redhat.com>
> cc: Marc Dionne <marc.dionne@auristor.com>
> cc: Jeffrey Altman <jaltman@auristor.com>
> cc: Eric Dumazet <edumazet@google.com>
> cc: "David S. Miller" <davem@davemloft.net>
> cc: Jakub Kicinski <kuba@kernel.org>
> cc: Paolo Abeni <pabeni@redhat.com>
> cc: Simon Horman <horms@kernel.org>
> cc: linux-afs@lists.infradead.org
> cc: stable@vger.kernel.org
> ---
> net/rxrpc/input.c | 25 ++++++++++++++++---------
> 1 file changed, 16 insertions(+), 9 deletions(-)
>=20
> diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
> index 73cafe6bfa9f..776fb96c79f2 100644
> --- a/net/rxrpc/input.c
> +++ b/net/rxrpc/input.c
> @@ -887,12 +887,14 @@ static void rxrpc_input_soft_ack_tq(struct =
rxrpc_call *call,
>    rxrpc_seq_t seq,
>    rxrpc_seq_t *lowest_nak)
> {
> - unsigned long old_reported =3D 0, flipped, new_acks =3D 0;
> + unsigned long prev_sack_mask =3D 0, flipped, new_acks =3D 0;
> unsigned long a_to_n, n_to_a =3D 0;
> - int new, a, n;
> + int new, a, n, prev_sack_nr;
>=20
> - if (tq->nr_reported_acks > 0)
> - old_reported =3D ~0UL >> (RXRPC_NR_TXQUEUE - tq->nr_reported_acks);
> + /* The SACK table could be shorter than the previous. */
> + prev_sack_nr =3D min(tq->nr_reported_acks, nr_reported);
> + if (prev_sack_nr > 0)
> + prev_sack_mask =3D ~0UL >> (RXRPC_NR_TXQUEUE - prev_sack_nr);
>=20
> _enter("{%x,%lx,%d},%lx,%d,%x",
>       tq->qbase, tq->segment_acked, tq->nr_reported_acks,
> @@ -903,7 +905,7 @@ static void rxrpc_input_soft_ack_tq(struct =
rxrpc_call *call,
> _debug("sack  %16lx %u", extracted_acks, nr_reported);
>=20
> /* See how many previously logged ACKs/NAKs have flipped. */
> - flipped =3D (tq->segment_acked ^ extracted_acks) & old_reported;
> + flipped =3D (tq->segment_acked ^ extracted_acks) & prev_sack_mask;
> if (flipped) {
> n_to_a =3D ~tq->segment_acked & flipped; /* Old NAK -> ACK */
> a_to_n =3D  tq->segment_acked & flipped; /* Old ACK -> NAK */
> @@ -919,9 +921,9 @@ static void rxrpc_input_soft_ack_tq(struct =
rxrpc_call *call,
> }
>=20
> /* See how many new ACKs/NAKs have been acquired. */
> - new =3D nr_reported - tq->nr_reported_acks;
> + new =3D nr_reported - prev_sack_nr;
> if (new > 0) {
> - new_acks =3D extracted_acks & ~old_reported;
> + new_acks =3D extracted_acks & ~prev_sack_mask;
> if (new_acks) {
> a =3D hweight_long(new_acks);
> n =3D new - a;
> @@ -936,8 +938,13 @@ static void rxrpc_input_soft_ack_tq(struct =
rxrpc_call *call,
> }
> }
>=20
> - tq->nr_reported_acks =3D nr_reported;
> - tq->segment_acked =3D extracted_acks;
> + if (nr_reported > tq->nr_reported_acks) {
> + tq->nr_reported_acks =3D nr_reported;
> + tq->segment_acked =3D extracted_acks;
> + } else {
> + tq->segment_acked &=3D ~prev_sack_mask;
> + tq->segment_acked |=3D extracted_acks;
> + }
> trace_rxrpc_apply_acks(call, tq);
>=20
> if (extracted_acks !=3D ~0UL) {
>=20

Something to consider for a subsequent change is whether it is =
appropriate to terminate the rx call if a truncated ACK packet is =
received.  At present rxrpc_input_ack() calls rxrpc_proto_abort(call, 0, =
rxrpc_eproto_ackr_short_sack) if the received ACK packet is too short to =
include the entire nr_acks array. =20

The implementation could process the array elements that are available =
and ignore the rest.  Aborting the call because the ACK packet was =
truncated in-transit is unnecessary.

Reviewed-by: Jeffrey Altman <jaltman@auristor.com =
<mailto:jaltman@auristor.com>>=

--Apple-Mail=_1DD95323-C761-4B52-A162-B5FFD2174C6E
Content-Disposition: attachment;
	filename=smime.p7s
Content-Type: application/pkcs7-signature;
	name=smime.p7s
Content-Transfer-Encoding: base64

MIAGCSqGSIb3DQEHAqCAMIACAQExDzANBglghkgBZQMEAgEFADCABgkqhkiG9w0BBwEAAKCCDRsw
ggY0MIIEHKADAgECAhBAAZimBAJ19t4m6OTgn3OxMA0GCSqGSIb3DQEBCwUAMDoxCzAJBgNVBAYT
AlVTMRIwEAYDVQQKEwlJZGVuVHJ1c3QxFzAVBgNVBAMTDlRydXN0SUQgQ0EgQTE0MB4XDTI1MDgx
NDAwMzg1N1oXDTI3MTEwMTAwMzc1N1owgcwxKDAmBgNVBAUTH0EwMTQxMEMwMDAwMDE5OEE2MDQw
MjY3MDAxMEYyNjIxGTAXBgNVBGETEE5UUlVTK05ZLTM1ODIyMzcxFTATBgNVBAoTDEF1cmlTdG9y
IEluYzEZMBcGA1UEAxMQSmVmZnJleSBFIEFsdG1hbjEPMA0GA1UEBBMGQWx0bWFuMRAwDgYDVQQq
EwdKZWZmcmV5MSMwIQYJKoZIhvcNAQkBFhRqYWx0bWFuQGF1cmlzdG9yLmNvbTELMAkGA1UEBhMC
VVMwggEiMA0GCSqGSIb3DQEBAQUAA4IBDwAwggEKAoIBAQDKtXD1tqgXxlJvgI10FM0ZvyWukq2I
eXgVhbgOk4k4PbRk1TvrGB04QatXac9soW7yHv6RhoovQ+URaXBEpBYxOE8Tsx+XfKZNkGbWj9bE
dWgi8HPb33rf8eKFuhjx1QEv/YtD7lGIp7RhKWC5kBfvyut8o3XJmJF0hCR1m663wsttrn89dwZc
zLU4JUjbTF0ukM0DbDk55ItDB4dXnW/uRfhrVuemMvbDily+etLCWsuJjtrjRBCQ805eYRHq5Lon
X3oNLdXituSHXLKvq+uChgFN/veDHKpeBnBWmoNtOQnV8fsq5NCz/WswIACeZj+xGmZsWx7fyuze
e78ZePfBAgMBAAGjggGhMIIBnTAMBgNVHRMBAf8EAjAAMA4GA1UdDwEB/wQEAwIE8DCBhAYIKwYB
BQUHAQEEeDB2MDAGCCsGAQUFBzABhiRodHRwOi8vY29tbWVyY2lhbC5vY3NwLmlkZW50cnVzdC5j
b20wQgYIKwYBBQUHMAKGNmh0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5jb20vY2VydHMvdHJ1
c3RpZGNhYTE0LnA3YzAfBgNVHSMEGDAWgBTC1ESZoHHPSFa+DI5oOFynt/dFvDAjBgNVHSAEHDAa
MAkGB2eBDAEFAwIwDQYLYIZIAYb5LwAGAgEwRQYDVR0fBD4wPDA6oDigNoY0aHR0cDovL3ZhbGlk
YXRpb24uaWRlbnRydXN0LmNvbS9jcmwvdHJ1c3RpZGNhYTE0LmNybDAfBgNVHREEGDAWgRRqYWx0
bWFuQGF1cmlzdG9yLmNvbTAdBgNVHQ4EFgQUY4JHedU4owyskKPvw4gOjSyBJZUwKQYDVR0lBCIw
IAYIKwYBBQUHAwIGCCsGAQUFBwMEBgorBgEEAYI3CgMMMA0GCSqGSIb3DQEBCwUAA4ICAQCeOjCs
cMFctL6UG8WBsFMIOHc7MpbrX7EIvO34SGVKhrbqS1RTIBQiVVWnQ4VI6qVw/n9dadUv4o1/F23s
0uXE8/lGJAGn51kkw1xHU+0PGODOTWvAQOiPhSmaXG5xM4BgleroGggumd8fHRSKFK7DIdWcMMNb
S6LpMAOUfXYzNBvcHbAcjJMHQ7N8pNXdEQDB9c6yIw4paVD6XDE5VFhLdf6749jGqSWXpyTMjXzr
PMaDyxKiNOtsUrdT/fh8+Xx84nGpwiV9PA9/cGSAPcAc/qMBgPb4Qj9met/RUvCHPWr68Zlirgx4
8W/7TTZFhXKZg3U+zCj4ASOfLJ6WT4PPoM+eLHbB402WNMFkQDmWBH4bMqUcbQWxarMxdQ/jHKTs
JIkvg+rTCbWbDm7hgJbnPEZrJEghy69Opa9+F1HB90AQmb41N1PLZytu8pCGBJufyqjzNU0eyWkH
JCwHDLFhoCENk/vujFCmsJUSh7a6ZMPSXf3PR4TPKkcgs9JBT0dyPGHEfC/Lp9ZHTGSO6zswK1Bd
dBufYi3xqHNBO/s7ft6gpNvht7oKUhVcjM7EmQCA6t2ok44PNfeG8rJZxiDv04IruCbzLFwkPczW
S5uCIuP3PWCfVtMnUPDamMVWAr4Ui/s6fy3TZbPUAPDjFRi7zpkFIKHlCS/HIHNR6Gr1lzCCBt8w
ggTHoAMCAQICEEABnXkvjN86LuUGtUHudhAwDQYJKoZIhvcNAQELBQAwTTELMAkGA1UEBhMCVVMx
EjAQBgNVBAoTCUlkZW5UcnVzdDEqMCgGA1UEAxMhSWRlblRydXN0IFB1YmxpYyBTZWN0b3IgUm9v
dCBDQSAxMB4XDTI0MDEyMjAwMDAwMFoXDTI5MDExOTIzMDAwMFowOjELMAkGA1UEBhMCVVMxEjAQ
BgNVBAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQwggIiMA0GCSqGSIb3DQEB
AQUAA4ICDwAwggIKAoICAQDoqfW8senk2X/L7Viky0ZgZYnwlxqsE/vDQWARa1i7gZ0wRJ7ZOWIb
jYDccsGFBhCb8VLx1dershozyPcOizZ1LxAhstZhpz8KvKc4bHhu1+6ZJftmrDyAELLRu1gkPS0B
vongGBinxoTNo0XwafmS67jFRtYHe2VQSLvy0t9xRUsgdEeYgCUAnKO5eRVQMmBBNhnsTFtO5FzN
mNKnuw/TDcBbOpGrQ1FSCuOZTHw3njDtZGqiRXSruX3MCpV190CefwryeGLXCsawSz2wMQZkqtjY
V9Au73Zrqg1yDVj9KGKoRnJ8cUcg1Inxs/+Bo3xcM43y2h10yDrSWFTfvPSQhUJwYKHCYJSVQLFb
eH9vxFJeLlewivaKQMGEg8PpnjevzDu8PVVzr9gkWcLubhztussqdAPF+dvyXIYJb/7l6idZkS4N
eHAsrAtcv+UF+SGzSS5F28s376Kx35LUaJeOW4hQOjSj/118F9cyYAd2WlgGdBdaK2PSvH7aANZQ
fyEhNNMzk2GP83pHXXeXy+09LkTcIlgXr2rrXepxP+WBp+Ihu4Jh5uZWQkpGUUNqKSjxIpUJ6sDI
IgGIqSY/uBFSp2ff+4OLLS3Z+XQ9gBu1Szd3kQ8PrGXAI5DXayXjM9YppsHld3OojXhoOsLdCji+
be0mAgvbNa6AaSJcT7RF3QIDAQABo4IBzDCCAcgwEgYDVR0TAQH/BAgwBgEB/wIBADAOBgNVHQ8B
Af8EBAMCAYYwgYEGCCsGAQUFBwEBBHUwczAsBggrBgEFBQcwAYYgaHR0cDovL3B1YmxpYy5vY3Nw
LmlkZW50cnVzdC5jb20wQwYIKwYBBQUHMAKGN2h0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5j
b20vcm9vdHMvcHVibGljcm9vdGNhMS5wN2MwHwYDVR0jBBgwFoAU43HgntinQtnbcZFrlJPrw6PR
FKMwXwYDVR0gBFgwVjBUBgRVHSAAMEwwSgYIKwYBBQUHAgEWPmh0dHBzOi8vc2VjdXJlLmlkZW50
cnVzdC5jb20vY2VydGlmaWNhdGVzL3BvbGljeS90cy9pbmRleC5odG1sMEYGA1UdHwQ/MD0wO6A5
oDeGNWh0dHA6Ly92YWxpZGF0aW9uLmlkZW50cnVzdC5jb20vY3JsL3B1YmxpY3Jvb3RjYTEuY3Js
MB0GA1UdDgQWBBTC1ESZoHHPSFa+DI5oOFynt/dFvDA1BgNVHSUELjAsBggrBgEFBQcDAgYIKwYB
BQUHAwQGCisGAQQBgjcKAwwGCisGAQQBgjcUAgIwDQYJKoZIhvcNAQELBQADggIBAFMQXQG7H1R8
fZipvC7h3kWPNOa2ViE5hCjProWq2fENSYznJ3aasF4pVZFqdYwUPu14DwtIKfkhaEbewXKCEz/x
oTrHf25cKaOkLvQ8mR8q1lPBNlUDbNmYUqH9ICSMO7JZE7MxGsC9FezC8bkbC4fz6UjRJAWHizEo
L8mXf4EvpCLZDmfwO4eq7Oqu2c7+KZLUbYRq2hDs5haL4NaRE3fC2XllYwwEqiHXJVW7sKk1VW3x
7vb1ipXVTMMGpytLpIg3/roD8LOj4l6VjjRBB2ZAD43R4+1kPjICSp0YcgftQZp70pFzR7hPQNR7
52aS0SolkNQkV4/+9lPBgSSY2tdhr91mK7Eb6RlZ0cgtGfowfZCn866ZtivXmf7rdp+TuzYWZrYa
sg1Khi8ZjDPyIEIxMMtcM6a7qt47JAXXOrccak7DoK457Aa3bXRaEVuNGdTVN1t/dw0EznfVcBxO
dXz/8ZL/R13vrDhB6RYSE30eyI/hjjynTXvUM8s+J30eiA012PiKZ/rjM6fhOQ/YY5CcNELFEEy3
BdN3psGfVlHIPgqDGWujWFxUh0Jw+VBU8J4IfO/mIUN0XynA0qvGg0Cu8WmyPaBGGHKV2UVdDYSj
3Oz9vRl6jAhK0FRQnBvunfboLIGuhDk1KElvpBkAqefuAIh+8Ai0dXScYTbbBaMOMYICpjCCAqIC
AQEwTjA6MQswCQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElE
IENBIEExNAIQQAGYpgQCdfbeJujk4J9zsTANBglghkgBZQMEAgEFAKCCASkwGAYJKoZIhvcNAQkD
MQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjcwMTAyMTcwNTQ0WjAvBgkqhkiG9w0BCQQx
IgQgSG29zm4EKU0glmdZxlKUsjgYFKsHUjhij4enWTJQHAswXQYJKwYBBAGCNxAEMVAwTjA6MQsw
CQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElEIENBIEExNAIQ
QAGYpgQCdfbeJujk4J9zsTBfBgsqhkiG9w0BCRACCzFQoE4wOjELMAkGA1UEBhMCVVMxEjAQBgNV
BAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQCEEABmKYEAnX23ibo5OCfc7Ew
DQYJKoZIhvcNAQELBQAEggEAjbAVJ0cY8RUc9RnCaW9Sfo4P6kD/N258hMbV0npMN5iLdaItDuiM
wTPRLQBtX7T1MhI48nBNKfHEqeH1qiMa94KrOGs6Ja2Yfq9F63g8Ku1aFcP9dGWrusnyBT0abCp8
CH7oaip4jHsvNIHXMx/9dZo4wIFKhTULoq5WTr5ewq8zCtU4EgqZLALm5rdwCh6vS6is/4VYYmoQ
eoYTFFI2Sc92NBrxJXr77T2Ac0AsHEX5RNMBqXtKngRsiQMP7BQCXzgHcGtnJ9buEggUIvTI0lns
mAzO4fY4XcnWRVtw1puGTHEz6HgmQAy1l61vqQbbfcOKdjhkvDViSFvBnh66JgAAAAAAAA==
--Apple-Mail=_1DD95323-C761-4B52-A162-B5FFD2174C6E--

