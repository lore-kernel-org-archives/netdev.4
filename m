Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=208.125.0.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798912279;
	b=LnWG0+W52QE8hN9HRoy12razbRs6KLkbQQ0dL4T/DXleM22TEUqOyaHYR5BAqKCVbeuW
	 BsymZvHfXIqyHf+OBi+LuTGBNaNGjZpcPFkN0Z2iO+iwPsnLlVOQHQKtnv/JgXq+1tkHo
	 NNQmNHBJ4dFANQeUYuvFkFLnnMP3ioSY6z1fYYwDFD9L6P4yWtqmuiCpUDE9vc/if8mrD
	 qLRDFMP7zk1/wruOETpkJM8yWJGFo4Zit+I82HfxbqximcjSE0z5XK2QzypA59gHBrN4S
	 7ykNb2mqCdsZCo39LO9cRr49zJhFaZPCnsdC51EsaJad7g78vAPb8X9IE6r8pcVRLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798912279;
	h=DMARC-Filter:DKIM-Signature:X-MDAV-Result:X-MDAV-Processed:Received:
	 X-Spam-Processed:X-MDRemoteIP:X-MDHelo:X-MDArrival-Date:
	 X-Authenticated-Sender:X-Return-Path:X-Envelope-From:
	 X-MDaemon-Deliver-To:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-MDCFSigsAdded;
	bh=2Emrkol2c0f0FcHmTyF7V6lV8MLs5j5AXF9vV5fD9ys=;
	b=GAVQgHKQn1fgt6QttrQ5uiM6AwbRryHpRfMXV5DmAwK8HI4folOLb3up9GT9krHbs9Qe
	 +7WTg4zYOxgRPVzv24nqiwfpuf6uQ+V9Eqcuy2LmaFqrteEb/tW24Nr6roNPWRgMAYXc4
	 EZnxncrPaKc9wzxCjNBCdToNgaCNsxWDEwgN/VK98cGFkcNdeEQLBBCm3TXlsL2kofYpK
	 qFm2eA+0+H5UDqkZsjhdg1XBVCQ2qXpmpSSOb/S5Ie/UWHDH0/bojsOHdoGxXCsiLWzji
	 MgLWqf4bNf2oTYQ64e8j3p5+f+doWeVPj1Kc4oGXCEjWmWX85L84zzZBbhHLDydW3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=auristor.com;
	spf=pass smtp.mailfrom=auristor.com;
	dkim=pass header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b="prDnV/qu";
	arc=none smtp.remote-ip=208.125.0.237
Received: from monticello.secure-endpoints.com (monticello.secure-endpoints.com [208.125.0.237])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63C1606A684
	for <netdev@vger.kernel.org>; Sat,  2 Jan 2027 17:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C63C1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=auristor.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=auristor.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=auristor.com header.i=jaltman@auristor.com header.a=rsa-sha256 header.s=MDaemon header.b=prDnV/qu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=auristor.com; s=MDaemon; r=y; l=9215; t=1798912235;
	x=1799517035; i=jaltman@auristor.com; q=dns/txt; h=Content-Type:
	Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	Content-Transfer-Encoding:Message-Id:References:To; z=Received:=
	20from=20smtpclient.apple=20([66.108.136.248])=20by=20auristor.c
	om=20(208.125.0.237)=20(MDaemon=20PRO=20v26.5.2)=20=0D=0A=09with
	=20ESMTPSA=20id=20md5001006096408.msg=3B=20Sat,=2002=20Jan=20202
	7=2012=3A50=3A34=20-0500|Content-Type:=20multipart/signed=3B=0D=
	0A=09boundary=3D"Apple-Mail=3D_8018382A-990A-4483-9912-2395AC9CF
	5AC"=3B=0D=0A=09protocol=3D"application/pkcs7-signature"=3B=0D=0
	A=09micalg=3Dsha-256|Mime-Version:=201.0=20(Mac=20OS=20X=20Mail=
	2016.0=20\(3901.300.60.1.1\))|Subject:=20Re=3A=20[PATCH=20net=20
	3/7]=20rxrpc=3A=20Fix=20time=20unit=20conversion=20truncation|Fr
	om:=20Jeffrey=20Altman=20<jaltman@auristor.com>|In-Reply-To:=20<
	20270101004623.2197878-4-dhowells@redhat.com>|Date:=20Sat,=202=2
	0Jan=202027=2012=3A51=3A01=20-0500|Cc:=20netdev@vger.kernel.org,
	=0D=0A=20Marc=20Dionne=20<marc.dionne@auristor.com>,=0D=0A=20Jak
	ub=20Kicinski=20<kuba@kernel.org>,=0D=0A=20"David=20S.=20Miller"
	=20<davem@davemloft.net>,=0D=0A=20Eric=20Dumazet=20<edumazet@goo
	gle.com>,=0D=0A=20Paolo=20Abeni=20<pabeni@redhat.com>,=0D=0A=20S
	imon=20Horman=20<horms@kernel.org>,=0D=0A=20linux-afs@lists.infr
	adead.org,=0D=0A=20linux-kernel@vger.kernel.org,=0D=0A=20stable@
	vger.kernel.org|Content-Transfer-Encoding:=20quoted-printable|Me
	ssage-Id:=20<5A837120-2DAB-42EC-B886-AF1D43AFE688@auristor.com>|
	References:=20<20270101004623.2197878-1-dhowells@redhat.com>=0D=
	0A=20<20270101004623.2197878-4-dhowells@redhat.com>|To:=20David=
	20Howells=20<dhowells@redhat.com>; bh=2Emrkol2c0f0FcHmTyF7V6lV8M
	Ls5j5AXF9vV5fD9ys=; b=prDnV/qua6sAt+36NASSjeCa8zhiBKHatG467qhGcM
	6w/dh/iBU5gavtl5SSTQyZrB+NgEFdHRKFW/xOwE+HbydvUSeTcLefICchg0kcHk
	owPjs1yxY5WqQi2STx1lH3SRWKH3c87dRd9zTSZ5ald7UYORl7g3dRvQsw/VjtN3
	w=
X-MDAV-Result: clean
X-MDAV-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 12:50:35 -0500
Received: from smtpclient.apple ([66.108.136.248]) by auristor.com (208.125.0.237) (MDaemon PRO v26.5.2) 
	with ESMTPSA id md5001006096408.msg; Sat, 02 Jan 2027 12:50:34 -0500
X-Spam-Processed: monticello.secure-endpoints.com, Sat, 02 Jan 2027 12:50:34 -0500
	(not processed: message from trusted or authenticated source)
X-MDRemoteIP: 66.108.136.248
X-MDHelo: smtpclient.apple
X-MDArrival-Date: Sat, 02 Jan 2027 12:50:34 -0500
X-Authenticated-Sender: jaltman@auristor.com
X-Return-Path: prvs=1827c3e134=jaltman@auristor.com
X-Envelope-From: jaltman@auristor.com
X-MDaemon-Deliver-To: netdev@vger.kernel.org
Content-Type: multipart/signed;
	boundary="Apple-Mail=_8018382A-990A-4483-9912-2395AC9CF5AC";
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
Subject: Re: [PATCH net 3/7] rxrpc: Fix time unit conversion truncation
From: Jeffrey Altman <jaltman@auristor.com>
In-Reply-To: <20270101004623.2197878-4-dhowells@redhat.com>
Date: Sat, 2 Jan 2027 12:51:01 -0500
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
Message-Id: <5A837120-2DAB-42EC-B886-AF1D43AFE688@auristor.com>
References: <20270101004623.2197878-1-dhowells@redhat.com>
 <20270101004623.2197878-4-dhowells@redhat.com>
To: David Howells <dhowells@redhat.com>
X-Mailer: Apple Mail (2.3901.300.60.1.1)
X-MDCFSigsAdded: auristor.com


--Apple-Mail=_8018382A-990A-4483-9912-2395AC9CF5AC
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8

> On Dec 31, 2026, at 7:46=E2=80=AFPM, David Howells =
<dhowells@redhat.com> wrote:
>=20
> Fix three integer truncations on 32-bit arches in which a time unit
> conversion is performed that multiplies a 32-bit microsecond value by =
a
> largish number without first casting it to a 64-bit number.
>=20
> One of these bugs was found by Sashiko and the other two by =
Claude-opus-5-5
> run locally.
>=20
> Fixes: 5086d9a9dfec ("rxrpc: Move the cwnd degradation after =
transmitting packets")
> Fixes: 153f90a066dd ("rxrpc: Use ktimes for call timeout tracking and =
set the timer lazily")
> Fixes: 7c482665931b ("rxrpc: Implement RACK/TLP to deal with =
transmission stalls [RFC8985]")
> Link: =
https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261020201258.290827-=
1-dhowells%40redhat.com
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
> net/rxrpc/call_event.c | 2 +-
> net/rxrpc/input.c      | 2 +-
> net/rxrpc/input_rack.c | 2 +-
> 3 files changed, 3 insertions(+), 3 deletions(-)
>=20
> diff --git a/net/rxrpc/call_event.c b/net/rxrpc/call_event.c
> index d97df4dd7995..4def732352e9 100644
> --- a/net/rxrpc/call_event.c
> +++ b/net/rxrpc/call_event.c
> @@ -45,7 +45,7 @@ void rxrpc_propose_delay_ACK(struct rxrpc_call =
*call, rxrpc_serial_t serial,
> trace_rxrpc_propose_ack(call, why, RXRPC_ACK_DELAY, serial);
>=20
> if (call->srtt_us)
> - delay =3D (call->srtt_us >> 3) * NSEC_PER_USEC;
> + delay =3D ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
> else
> delay =3D ms_to_ktime(READ_ONCE(rxrpc_soft_ack_delay));
> ktime_add_ms(delay, call->tx_backoff);
> diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
> index 776fb96c79f2..cb34b428336e 100644
> --- a/net/rxrpc/input.c
> +++ b/net/rxrpc/input.c
> @@ -185,7 +185,7 @@ void rxrpc_congestion_degrade(struct rxrpc_call =
*call)
>    __rxrpc_call_state(call) =3D=3D RXRPC_CALL_CLIENT_AWAIT_REPLY)
> return;
>=20
> - rtt =3D ns_to_ktime(call->srtt_us * (NSEC_PER_USEC / 8));
> + rtt =3D ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 8));
> now =3D ktime_get_real();
> time_since =3D ktime_sub(now, call->tx_last_sent);
> if (ktime_before(time_since, rtt))
> diff --git a/net/rxrpc/input_rack.c b/net/rxrpc/input_rack.c
> index 072e1d9ecb2e..bd29c53af04a 100644
> --- a/net/rxrpc/input_rack.c
> +++ b/net/rxrpc/input_rack.c
> @@ -296,7 +296,7 @@ ktime_t rxrpc_tlp_calc_pto(struct rxrpc_call =
*call, ktime_t now)
>=20
> if (call->rtt_count > 0) {
> /* Use 2*SRTT as the timeout. */
> - pto =3D ns_to_ktime(call->srtt_us * NSEC_PER_USEC / 4);
> + pto =3D ns_to_ktime((u64)call->srtt_us * (NSEC_PER_USEC / 4));
> if (flight_size)
> pto =3D ktime_add(pto, call->tlp_max_ack_delay);
> } else {
>=20

Reviewed-by: Jeffrey Altman <jaltman@auristor.com =
<mailto:jaltman@auristor.com>>


--Apple-Mail=_8018382A-990A-4483-9912-2395AC9CF5AC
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
MQsGCSqGSIb3DQEHATAcBgkqhkiG9w0BCQUxDxcNMjcwMTAyMTc1MTAxWjAvBgkqhkiG9w0BCQQx
IgQgS21t9QYBCvkOzepKFgfW8ONIixxwVF451pwUPmT0t0kwXQYJKwYBBAGCNxAEMVAwTjA6MQsw
CQYDVQQGEwJVUzESMBAGA1UEChMJSWRlblRydXN0MRcwFQYDVQQDEw5UcnVzdElEIENBIEExNAIQ
QAGYpgQCdfbeJujk4J9zsTBfBgsqhkiG9w0BCRACCzFQoE4wOjELMAkGA1UEBhMCVVMxEjAQBgNV
BAoTCUlkZW5UcnVzdDEXMBUGA1UEAxMOVHJ1c3RJRCBDQSBBMTQCEEABmKYEAnX23ibo5OCfc7Ew
DQYJKoZIhvcNAQELBQAEggEAMQSwMYKVOpKUSk67cXmnqLuJmlyJhCejNhVLe1a7o68E5vAt/ULG
um68BJxgphNnL+R/CrvsfVO67u8pzdm9LTJx+JrmoAgqe7hoE7LhS/O4MrgfK/+/OAyTQV06D0gQ
lB2Wylb9bOPzimH4jC4Y02CGbUtsgUw7fq35pSqwT4hFrzWPBqn2g/J3BJxAPBYqK3Zu/VmParsh
Tn7xI7yQBhEn00TENUEmMsWXpOemhB0ecUOCesKwXZHFi9urdi0IfZI811bGH8aXcA+g1wMpTdNl
Whqu98f6vc52/SBxSi/rPXOCqf7wk+TM+s8AL6mhto5pG1o1VmR1mqi4xMR4kgAAAAAAAA==
--Apple-Mail=_8018382A-990A-4483-9912-2395AC9CF5AC--

